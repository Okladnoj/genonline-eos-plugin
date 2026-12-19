// SPDX-License-Identifier: MIT
#include "core/platform_retry.h"

namespace genonline_eos
{

void PlatformRetry::Begin(uint64_t nowMs)
{
	m_armed = true;
	m_attempts = 0;
	m_nextMs = nowMs + kIntervalMs;
}

bool PlatformRetry::Due(uint64_t nowMs)
{
	if (!m_armed || Exhausted() || nowMs < m_nextMs)
	{
		return false;
	}
	++m_attempts;
	m_nextMs = nowMs + kIntervalMs;
	return true;
}

void PlatformRetry::Finish()
{
	m_armed = false;
}

} // namespace genonline_eos
