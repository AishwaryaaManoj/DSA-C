#include <stdio.h>

int max(int a, int b) {
    return (a > b) ? a : b;
}

int knapsackDP(int n, int W, int wt[], int val[]) {
    int i, j;
    int dp[n + 1][W + 1];

    for (i = 0; i <= n; i++) {
        for (j = 0; j <= W; j++) {
            if (i == 0 || j == 0)
                dp[i][j] = 0;
            else if (wt[i - 1] <= j)
                dp[i][j] = max(val[i - 1] + dp[i - 1][j - wt[i - 1]],
                               dp[i - 1][j]);
            else
                dp[i][j] = dp[i - 1][j];
        }
    }

    return dp[n][W];
}

int main() {
    int n, W, i;

    printf("Enter number of items: ");
    scanf("%d", &n);

    int wt[n], val[n];

    printf("Enter weight and value:\n");
    for (i = 0; i < n; i++)
        scanf("%d%d", &wt[i], &val[i]);

    printf("Enter capacity: ");
    scanf("%d", &W);

    printf("Maximum value: %d", knapsackDP(n, W, wt, val));

    return 0;
}
