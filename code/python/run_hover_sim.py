from pathlib import Path
import matplotlib.pyplot as plt
from nano225.pid import PIDGains
from nano225.sim import simulate_altitude_hover


def main() -> None:
    result = simulate_altitude_hover(gains=PIDGains(kp=4.8, ki=2.1, kd=1.4))
    print(f"Peak steady hover error: {result.variance_m * 100:.2f} cm")
    print(f"RMS steady hover error:  {result.rms_error_m * 100:.2f} cm")

    out = Path("outputs")
    out.mkdir(exist_ok=True)
    fig, ax = plt.subplots(figsize=(9, 4))
    ax.plot(result.t, result.z)
    ax.axhline(1.0, linestyle="--")
    ax.set_xlabel("time [s]")
    ax.set_ylabel("altitude [m]")
    ax.set_title("Nano225 simplified altitude hover simulation")
    fig.tight_layout()
    fig.savefig(out / "hover_response.png", dpi=180)


if __name__ == "__main__":
    main()
