#include <iostream>

extern "C" int asmMain();
extern "C" void promptUser();
extern "C" int getInt();
extern "C" void displaySum(int sum);

void promptUser() {
    std::cout << "Choose 2 Numbers 'x y': ";
}

int getInt() {
    int input;

    std::cin >> input;

    return input;
}

void displaySum(int sum) {
    std::cout << sum << std::endl;
}

int main() {
    asmMain();
    return 0;
}