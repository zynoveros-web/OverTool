#!/usr/bin/env python3
"""OverTool Phone Intelligence — public numbering metadata only."""
import sys

try:
    import phonenumbers
    from phonenumbers import carrier, geocoder, timezone
except ImportError:
    print("[!] Missing Python package: phonenumbers")
    print("    Run ./install.sh to install the required dependency.")
    raise SystemExit(1)


def main():
    print("\n  PHONE INTELLIGENCE // PUBLIC NUMBERING DATA")
    raw = input("\n  Phone number (include country code, e.g. +1...): ").strip()
    if not raw:
        print("[!] No number entered.")
        return
    try:
        number = phonenumbers.parse(raw, None)
    except phonenumbers.NumberParseException as exc:
        print(f"[!] Could not parse number: {exc}")
        return

    valid = phonenumbers.is_valid_number(number)
    possible = phonenumbers.is_possible_number(number)
    region = phonenumbers.region_code_for_number(number) or "Unknown"
    location = geocoder.description_for_number(number, "en") or "Not available"
    provider = carrier.name_for_number(number, "en") or "Not available"
    zones = ", ".join(timezone.time_zones_for_number(number)) or "Not available"
    kind = phonenumbers.number_type(number)
    kind_names = {
        phonenumbers.PhoneNumberType.MOBILE: "Mobile",
        phonenumbers.PhoneNumberType.FIXED_LINE: "Landline",
        phonenumbers.PhoneNumberType.FIXED_LINE_OR_MOBILE: "Landline or mobile",
        phonenumbers.PhoneNumberType.VOIP: "VoIP",
        phonenumbers.PhoneNumberType.TOLL_FREE: "Toll-free",
        phonenumbers.PhoneNumberType.PREMIUM_RATE: "Premium-rate",
        phonenumbers.PhoneNumberType.SHARED_COST: "Shared-cost",
        phonenumbers.PhoneNumberType.PERSONAL_NUMBER: "Personal number",
        phonenumbers.PhoneNumberType.PAGER: "Pager",
        phonenumbers.PhoneNumberType.UAN: "UAN",
        phonenumbers.PhoneNumberType.VOICEMAIL: "Voicemail",
    }
    kind_label = kind_names.get(kind, "Unknown / unavailable")
    print("\n  ┌──────────────────────────────────────────────────")
    print(f"  │ Number             : {phonenumbers.format_number(number, phonenumbers.PhoneNumberFormat.INTERNATIONAL)}")
    print(f"  │ Country calling code: +{number.country_code}")
    print(f"  │ Region code        : {region}")
    print(f"  │ Numbering location : {location}")
    print(f"  │ Carrier metadata   : {provider}")
    print(f"  │ Number type        : {kind_label}")
    print(f"  │ Possible format    : {'YES' if possible else 'NO'}")
    print(f"  │ Valid number       : {'YES' if valid else 'NO'}")
    print(f"  │ Time zone(s)       : {zones}")
    print("  └──────────────────────────────────────────────────")
    print("\n  DEVICE MODEL        : NOT DISCLOSED BY PHONE NUMBER")
    print("  HOME ADDRESS        : NOT AVAILABLE FROM NUMBERING DATA")
    print("\n  Note: location is numbering metadata, not live GPS or a person's residence.")
    print("  Carrier and number type can be missing or outdated, especially after porting.")


if __name__ == "__main__":
    main()
