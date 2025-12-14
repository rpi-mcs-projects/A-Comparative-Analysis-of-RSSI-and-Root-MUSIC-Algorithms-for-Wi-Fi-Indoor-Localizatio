# A Comparative Analysis of RSSI and Root-MUSIC Algorithms for Wi-Fi Indoor Localization

This project contains MATLAB simulation code for a comparative analysis of the Root-MUSIC algorithm and RSSI-based ranging under the IEEE 802.11 TGn complex channel models.


## File Structure

| Filename | Description |
| :--- | :--- |
| `root_music_vs_rssi.m` | The main simulation script that compares the distance estimation performance of Root-MUSIC and RSSI-based ranging for all nine defined channel scenarios (Model A-F, including LOS/NLOS variant). Outputs include a comparison of performance metrics (median error, 90th percentile error) and estimated distance vs true distance plots for both the Root-MUSIC and the RSSI methods.|
| `root_music.m` | Implementation of the Root-MUSIC algorithm. |
| `heatmap.m` | A simulation script that analyze the influence of the Root-MUSIC model order on the median absolute error of distance estimation. The main output is a Root-MUSIC median absolute error heatmap|


## How to Run the Code

* MATLAB (R2024b or newer recommended). No specific MATLAB toolboxes are required.
* Ensure all `.m` files are in the same working directory in MATLAB.
* Run the corresponding script based on the analysis you want to perform.
* Different results can be obtained by modifying the corresponding parameters according to the comments.


## Code Runtime Estimation

The execution time depends on your CPU performance and the set values for observations, distances, and the number of model orders tested.

* `root_music_vs_rssi.m`: (9 models * 100 distance points * 1000 observations) 1 - 5 minutes.
* `heatmap` : (9 models * 100 distance points * 32 model order values) 5 - 10 minutes.

## Dataset Requirements
All necessary model parameters (path delays and power profiles for Models A-F) are included within the MATLAB script. For detailed specifications of the IEEE 802.11 TGn channel models used in this simulation, please refer to the official documentation: [IEEE 802.11 TGn Channel Models Document](https://mentor.ieee.org/802.11/dcn/03/11-03-0940-04-000n-tgn-channel-models.doc)
