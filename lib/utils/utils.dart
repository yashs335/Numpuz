bool isListSorted(List<int> gameData) {
  print(gameData);
  late List<int> list = [...gameData];
  list.remove(0);
  if (list.isEmpty || list.length == 1) {
    return true;
  }

  for (int i = 0; i < list.length - 1; i++) {
    if (list[i] > list[i + 1]) {
      return false;
    }
  }

  return true;
}
