# K01 IMS bring-up

This is the GPL-2.0 Android 11 port of krazey/ims from the W2017
device/samsung/veyronltectc tree at 8b93278b84e50611d17e06bf36b835a268b287d3.
README-A11.md describes that source device. Its results do not apply to K01.

K01 uses a separate Soong module name so both devices can share a source
checkout. The Android 11 dynamic feature query offers MMTEL on slot 0 only.
The platform overlay declares device support and leaves carrier availability
to CarrierConfig. No modem-side IMS voice override is required for this client.

Check LTE packet registration before diagnosing the IMS APN, P-CSCF discovery,
SIP registration, or audio. A bound service alone does not prove VoLTE works.
