// SPDX-License-Identifier: MIT
// When the plugin recreates the EOS platform for an Easy Anti-Cheat client that loads after the game started. Pure logic without EOS.
#pragma once

#include <cstdint>

namespace genonline_eos
{

// Under Wine the Easy Anti-Cheat bootstrapper maps its client while the game already runs, and EOS only finds a client
// that is present when the platform is created. The platform is then created again a few times until the client shows up.
class PlatformRetry
{
public:
	static constexpr uint64_t kIntervalMs = 2000;
	static constexpr int kMaxAttempts = 5;

	// Arms the schedule. The first attempt is due one interval after nowMs.
	void Begin(uint64_t nowMs);

	// True when an attempt is due at nowMs. Counts the attempt and schedules the next one.
	bool Due(uint64_t nowMs);

	// Disarms the schedule.
	void Finish();

	bool Armed() const
	{
		return m_armed;
	}

	// True when every attempt ran.
	bool Exhausted() const
	{
		return m_attempts >= kMaxAttempts;
	}

	int Attempts() const
	{
		return m_attempts;
	}

private:
	bool m_armed = false;
	int m_attempts = 0;
	uint64_t m_nextMs = 0;
};

} // namespace genonline_eos
