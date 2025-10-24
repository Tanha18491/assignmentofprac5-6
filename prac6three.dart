enum Gender { male, female, others }

void main() {
  print("All Gender values:");

  Gender.values.forEach((gender) {
    print(gender);
  });
}
