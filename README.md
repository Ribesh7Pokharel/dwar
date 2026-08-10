# Dwar — interactive concept demo (Flutter)

A security and visitor management app for apartment buildings and
short-stay rentals in Nepal — built for a market where the "gate" is
still mostly a guard, a paper register, and memory.

A real, playable Flutter app. Mock data only, no backend, no persistence
(resets on restart) — but everything on screen actually works: forms
submit, buttons change real state, lists update live. Safe to demo
offline, on a plane, in a meeting with no wifi.

Three tabs at the bottom:

- **Guard Gate** — flip between "I am: Guard" and "I am: Resident."
  As guard, log a real visitor (name, purpose, unit) and send it for
  approval. As resident, switch unit and actually approve or deny what
  the guard sent — updates instantly on both sides since they share the
  same in-memory state.
- **Guest Gate** — flip between "I am: Host" and "I am: Guard."
  As host, book a guest with a real name, real date picker, and unit.
  Tap "Simulate guest verifying ID" to move it to verified (stands in for
  the guest doing this on their own phone). As guard, scan/confirm entry
  for anyone verified.
- **Log** — a live, combined activity feed of everything approved,
  denied, or checked in across both flows.

## Status

🚧 **Early prototype**, used to pitch and validate the idea — not a
production build. See "What's deliberately faked" below before treating
any of this as close to shippable.

## Run it

Since you're already on FVM for your ZUM Nepal work, from inside the project:

```bash
fvm flutter pub get
fvm flutter run
```

Or without FVM, any recent stable Flutter (3.24+) should work fine:

```bash
flutter pub get
flutter run
```

Point it at your Galaxy S8 over USB debugging, or any emulator/iOS simulator.

## Structure

lib/
main.dart # entry point
theme.dart # brand colors + ThemeData
state/app_state.dart # in-memory models + ChangeNotifier store (the "backend")
screens/
home_shell.dart # bottom nav tying the three tabs together
guard_gate_tab.dart # guard/resident visitor flow, fully interactive
guest_gate_tab.dart # host/guard guest verification flow, fully interactive
log_tab.dart # live combined activity log
widgets/shared.dart # form fields, dropdowns, badges, cards, role switch

## What's deliberately faked

- One phone plays both roles in each flow (guard AND resident, host AND
  guard) via the "I am:" switch — no second device, no real push
  notification.
- No real camera, no real ID upload, no real QR generation/scanning — all
  placeholder UI standing in for those moments.
- State is in-memory only (`ChangeNotifier`, no database) — closing the
  app resets everything.
- Fonts use system serif/sans/mono fallbacks so there's zero extra
  dependency to install — swap in real brand fonts once the look is
  settled.
- No analytics, no crash reporting, no real network calls anywhere.

## Background

There's already at least one competitor in this space in Nepal (AITC
Homes), plus established players in India (MyGate, NoBrokerHood). The bet
here is a sharper wedge — guard/visitor UX, and specifically the
short-stay/Airbnb verification angle, which none of the existing players
seem to focus on.

## Next steps

- [ ] Validate with real apartment committees and short-stay hosts
- [ ] Decide which wedge to lead with (Guard Gate vs Guest Gate vs both)
- [ ] Real backend + auth (residents, guards, hosts as distinct account types)
- [ ] Real ID verification integration
- [ ] Two-device live demo — guard's phone actually pinging a resident's
      phone in real time (needs a small real backend, even a Firebase emulator)
- [ ] Payment rails (eSewa / Khalti / ConnectIPS) once billing is in scope
