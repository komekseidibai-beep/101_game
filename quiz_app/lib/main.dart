import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const Game101App());

const bg = Color(0xFF10151B);
const panel = Color(0xFF1B242C);
const mint = Color(0xFFB9F27C);

class Game101App extends StatelessWidget {
  const Game101App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: bg,
          colorScheme: ColorScheme.fromSeed(
              seedColor: mint, brightness: Brightness.dark),
          textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Roboto'),
        ),
        home: const LobbyPage(),
      );
}

enum Suit { hearts, diamonds, clubs, spades }

extension SuitView on Suit {
  String get symbol => ['♥', '♦', '♣', '♠'][index];
  String get label => ['Червы', 'Бубны', 'Трефы', 'Пики'][index];
  Color get color =>
      index < 2 ? const Color(0xFFE76670) : const Color(0xFF202A33);
}

class PlayingCard {
  final int rank;
  final Suit suit;
  const PlayingCard(this.rank, this.suit);
  String get face => switch (rank) {
        11 => 'В',
        12 => 'Д',
        13 => 'К',
        14 => 'Т',
        _ => '$rank'
      };
  int get points => switch (rank) {
        7 => 7,
        8 => 8,
        9 => 0,
        10 => 10,
        11 => 2,
        12 => 3,
        13 => 4,
        14 => 11,
        _ => 6
      };
  bool matches(PlayingCard top, Suit activeSuit) =>
      rank == 12 || suit == activeSuit || rank == top.rank;
}

class LobbyPage extends StatefulWidget {
  const LobbyPage({super.key});
  @override
  State<LobbyPage> createState() => _LobbyPageState();
}

class _LobbyPageState extends State<LobbyPage> {
  int coins = 2500;
  int players = 4;
  int bet = 100;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
              children: [
                Row(children: [
                  const Icon(Icons.bolt, color: mint, size: 30),
                  const SizedBox(width: 8),
                  const Text('101',
                      style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1)),
                  const Spacer(),
                  coinPill(coins)
                ]),
                const SizedBox(height: 32),
                Container(
                    height: 220,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: const LinearGradient(
                            colors: [Color(0xFF263E35), Color(0xFF17251F)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    child: Stack(children: [
                      Positioned(
                          left: 22,
                          top: 22,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('КАРТОЧНАЯ ИГРА',
                                    style: TextStyle(
                                        color: mint,
                                        fontSize: 11,
                                        letterSpacing: 2,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(height: 8),
                                Text('Дойди до 101',
                                    style: TextStyle(
                                        fontSize: 27,
                                        fontWeight: FontWeight.w800)),
                                SizedBox(height: 5),
                                Text('и останься последним за столом',
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 13))
                              ])),
                      Positioned(
                          right: 22,
                          bottom: 20,
                          child: Transform.rotate(
                              angle: .18,
                              child: const PlayingCardTile(
                                  card: PlayingCard(12, Suit.hearts),
                                  width: 78,
                                  height: 108))),
                      Positioned(
                          right: 75,
                          bottom: 16,
                          child: Transform.rotate(
                              angle: -.13,
                              child: const PlayingCardTile(
                                  card: PlayingCard(7, Suit.clubs),
                                  width: 78,
                                  height: 108)))
                    ])),
                const SizedBox(height: 25),
                const Text('БЫСТРАЯ ИГРА',
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.white54,
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                        color: panel, borderRadius: BorderRadius.circular(20)),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Игроки за столом',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.white70)),
                          const SizedBox(height: 12),
                          Row(children: [
                            for (int n = 2; n <= 6; n++)
                              Expanded(
                                  child: Padding(
                                      padding: const EdgeInsets.only(right: 7),
                                      child: GestureDetector(
                                          onTap: () =>
                                              setState(() => players = n),
                                          child: Container(
                                              height: 42,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                  color: players == n
                                                      ? mint
                                                      : const Color(0xFF27313A),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12)),
                                              child: Text('$n',
                                                  style: TextStyle(
                                                      color: players == n
                                                          ? bg
                                                          : Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold))))))
                          ]),
                          const SizedBox(height: 20),
                          Row(children: [
                            const Text('Ставка',
                                style: TextStyle(
                                    fontSize: 14, color: Colors.white70)),
                            const Spacer(),
                            IconButton(
                                onPressed: () =>
                                    setState(() => bet = max(10, bet - 50)),
                                icon: const Icon(Icons.remove_circle_outline)),
                            Text('$bet',
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            IconButton(
                                onPressed: () =>
                                    setState(() => bet = min(coins, bet + 50)),
                                icon: const Icon(Icons.add_circle_outline)),
                            const Icon(Icons.monetization_on,
                                color: mint, size: 18)
                          ]),
                          const SizedBox(height: 10),
                          SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: FilledButton(
                                  onPressed: coins >= bet
                                      ? () {
                                          setState(() => coins -= bet);
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (_) => GamePage(
                                                      players: players,
                                                      bet: bet,
                                                      initialCoins: coins,
                                                      onReward: (v) => setState(
                                                          () => coins += v))));
                                        }
                                      : null,
                                  style: FilledButton.styleFrom(
                                      backgroundColor: mint,
                                      foregroundColor: bg,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15))),
                                  child: const Text('Сесть за стол',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800)))),
                        ])),
                const SizedBox(height: 16),
                Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                        color: panel, borderRadius: BorderRadius.circular(20)),
                    child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('КАК ИГРАТЬ',
                              style: TextStyle(
                                  color: mint,
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11)),
                          SizedBox(height: 9),
                          Text(
                              'Клади карту той же масти или достоинства. Дама меняет масть, 7 передаёт штраф +2, туз пропускает ход. Если нечем ходить — возьми карту и реши, сыграть её или пропустить.',
                              style: TextStyle(
                                  height: 1.45,
                                  color: Colors.white70,
                                  fontSize: 13))
                        ])),
                const SizedBox(height: 12),
                const Text('Демо-стол с виртуальными монетами',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white38, fontSize: 11)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  final int players, bet, initialCoins;
  final ValueChanged<int> onReward;
  const GamePage(
      {super.key,
      required this.players,
      required this.bet,
      required this.initialCoins,
      required this.onReward});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Random random = Random();
  late List<List<PlayingCard>> hands;
  late List<PlayingCard> deck;
  final List<PlayingCard> discardPile = [];
  late PlayingCard top;
  late Suit activeSuit;
  final List<int> scores = [0, 0, 0, 0, 0, 0];
  int turn = 0, penalty = 0, pot = 0;
  bool finished = false,
      drawn = false,
      thinking = false,
      playedThisTurn = false,
      canChain = false,
      mustContinueSix = false;
  String message = 'Твой ход — выбери карту';
  int selected = -1;

  @override
  void initState() {
    super.initState();
    _newRound();
  }

  List<PlayingCard> _freshDeck() => [
        for (final s in Suit.values)
          for (int r = 6; r <= 14; r++) PlayingCard(r, s)
      ]..shuffle(random);
  void _newRound() {
    deck = _freshDeck();
    discardPile.clear();
    hands = List.generate(widget.players, (_) => <PlayingCard>[]);
    for (int k = 0; k < 4; k++) {
      for (final h in hands) {
        h.add(deck.removeLast());
      }
    }
    top = deck.removeLast();
    activeSuit = top.suit;
    turn = 0;
    penalty = 0;
    finished = false;
    drawn = false;
    playedThisTurn = false;
    canChain = false;
    mustContinueSix = false;
    mustContinueSix = false;
    selected = -1;
    while (top.rank == 7 || top.rank == 12 || top.rank == 14) {
      deck.insert(0, top);
      top = deck.removeLast();
      activeSuit = top.suit;
    }
    pot += widget.bet * widget.players;
    message = 'Твой ход — выбери карту';
    setState(() {});
  }

  bool _refillDeck() {
    if (deck.isNotEmpty) return true;
    if (discardPile.isEmpty) return false;
    deck = List<PlayingCard>.of(discardPile)..shuffle(random);
    discardPile.clear();
    return true;
  }

  PlayingCard? _takeFromDeck() {
    if (!_refillDeck()) return null;
    return deck.removeLast();
  }

  bool _legal(PlayingCard c) =>
      penalty > 0 ? c.rank == 7 : c.matches(top, activeSuit);
  void _draw() {
    if (finished || turn != 0) return;
    if (mustContinueSix) {
      if (hands[0].any(_legal)) return;
    } else if (drawn || playedThisTurn) {
      return;
    }
    if (!_refillDeck()) return;
    final hasPenalty = penalty > 0;
    if (hasPenalty) {
      for (var i = 0; i < penalty; i++) {
        final card = _takeFromDeck();
        if (card == null) break;
        hands[turn].add(card);
      }
    } else {
      final card = _takeFromDeck();
      if (card != null) hands[turn].add(card);
    }
    penalty = 0;
    drawn = true;
    final c = hands[turn].last;
    message = hasPenalty
        ? 'Взято карт: штраф выполнен. Пропусти ход'
        : _legal(c)
            ? 'Взята ${c.face}${c.suit.symbol}. Сыграй её или пропусти ход'
            : 'Стопка закончилась. Пропусти ход';
    setState(() {});
  }

  Future<void> _play(int idx) async {
    if (finished || turn != 0 || idx < 0 || idx >= hands[0].length) return;
    if (playedThisTurn && !canChain) return;
    final c = hands[0][idx];
    if (!_legal(c)) {
      setState(() => message = penalty > 0
          ? 'Нужно положить 7 или взять $penalty карты'
          : 'Эта карта сейчас не подходит');
      return;
    }
    if (c.rank == 12) {
      final suit = await showModalBottomSheet<Suit>(
          context: context,
          backgroundColor: panel,
          builder: (ctx) => SafeArea(
              child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    const Text('Выбери новую масть',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    Wrap(
                        spacing: 10,
                        children: Suit.values
                            .map((s) => FilledButton.tonal(
                                onPressed: () => Navigator.pop(ctx, s),
                                child: Text('${s.symbol} ${s.label}')))
                            .toList())
                  ]))));
      if (suit == null) return;
      activeSuit = suit;
    }
    setState(() {
      hands[0].removeAt(idx);
      discardPile.add(top);
      top = c;
      if (c.rank != 12) activeSuit = c.suit;
      if (c.rank == 7) {
        penalty += 2;
      } else if (penalty > 0) penalty = 0;
      selected = -1;
      drawn = false;
      playedThisTurn = true;
      if (c.rank == 6) {
        canChain = true;
        mustContinueSix = true;
      } else if (mustContinueSix) {
        mustContinueSix = false;
      }
    });
    if (hands[0].isEmpty && !mustContinueSix) {
      _endRound(0, c.rank == 12);
      return;
    }
    if (c.rank == 14) {
      playedThisTurn = false;
      canChain = false;
      mustContinueSix = false;
      turn = widget.players > 2 ? 2 : 0;
      message = 'Туз пропустил следующего игрока';
      if (turn != 0) _botTurn();
    } else if (mustContinueSix) {
      message = 'После шестёрки обязательно положи подходящую карту';
    } else if (!canChain) {
      _finishMove();
      return;
    } else {
      message = penalty > 0
          ? 'Можно продолжить семёркой или завершить ход · штраф $penalty'
          : 'Можно выложить следующую подходящую карту или завершить ход';
    }
    setState(() {});
  }

  Future<void> _botTurn() async {
    if (turn == 0 || finished) return;
    thinking = true;
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted || finished) return;
    final hand = hands[turn];
    int idx = hand.indexWhere(_legal);
    if (idx >= 0) {
      final c = hand.removeAt(idx);
      discardPile.add(top);
      top = c;
      if (c.rank == 12) {
        activeSuit = Suit.values[random.nextInt(4)];
      } else {
        activeSuit = c.suit;
      }
      if (c.rank == 7) {
        penalty += 2;
      } else if (penalty > 0) penalty = 0;
      if (hand.isEmpty) {
        thinking = false;
        _endRound(turn, c.rank == 12);
        return;
      }
      if (c.rank == 14) {
        turn = (turn + 2) % widget.players;
      } else {
        turn = (turn + 1) % widget.players;
      }
      message = c.rank == 12
          ? 'Соперник сменил масть на ${activeSuit.label.toLowerCase()}'
          : 'Соперник сыграл ${c.face}${c.suit.symbol}';
    } else if (penalty > 0) {
      for (int i = 0; i < penalty; i++) {
        final card = _takeFromDeck();
        if (card == null) break;
        hand.add(card);
      }
      penalty = 0;
      turn = (turn + 1) % widget.players;
      message = 'Соперник взял карты';
    } else {
      final card = _takeFromDeck();
      if (card != null) hand.add(card);
      turn = (turn + 1) % widget.players;
      message = 'Соперник взял одну карту';
    }
    thinking = false;
    setState(() {});
    if (turn != 0) _botTurn();
  }

  void _skip() {
    if (turn != 0 || finished) return;
    turn = 1 % widget.players;
    drawn = false;
    playedThisTurn = false;
    canChain = false;
    message = 'Ты пропустил ход';
    setState(() {});
    _botTurn();
  }

  void _finishMove() {
    if (turn != 0 || finished || mustContinueSix) return;
    turn = 1 % widget.players;
    playedThisTurn = false;
    canChain = false;
    mustContinueSix = false;
    message = penalty > 0
        ? 'Следующий игрок должен взять $penalty карты или положить 7'
        : 'Ход соперника';
    setState(() {});
    _botTurn();
  }

  void _endRound(int winner, bool endedByQueen) {
    finished = true;
    thinking = false;
    for (int i = 0; i < widget.players; i++) {
      if (i == winner) {
        if (i == 0 && endedByQueen) scores[i] -= 20;
        continue;
      }
      final h = hands[i];
      int value = h.length == 1 && h.first.rank == 12
          ? 20
          : h.fold(0, (sum, c) => sum + c.points);
      scores[i] += value;
      if (scores[i] > 101) {
        scores[i] = -1;
      } else if (scores[i] == 101) scores[i] = 0;
    }
    if (winner == 0) widget.onReward(pot);
    message =
        winner == 0 ? 'Раунд выигран! Банк твой' : 'Раунд выиграл соперник';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) => Scaffold(
          body: SafeArea(
              child: Column(children: [
        Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(children: [
              IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back)),
              const Text('СТОЛ 101',
                  style: TextStyle(
                      fontWeight: FontWeight.w900, letterSpacing: 1.4)),
              const Spacer(),
              coinPill(widget.initialCoins + (finished && turn == 0 ? pot : 0))
            ])),
        _playersBar(),
        Expanded(
            child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    gradient: const LinearGradient(
                        colors: [Color(0xFF1A4739), Color(0xFF12372D)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                    border: Border.all(color: const Color(0xFF30644D))),
                child: Stack(children: [
                  Positioned(
                      top: 14,
                      left: 0,
                      right: 0,
                      child: Text('БАНК  $pot 🪙',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: mint,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1))),
                  Center(
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                        GestureDetector(
                            onTap: _draw,
                            child: Container(
                                width: 62,
                                height: 88,
                                decoration: BoxDecoration(
                                    color: const Color(0xFF23342E),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.white30)),
                                child: const Center(
                                    child: Icon(Icons.style,
                                        color: Colors.white70, size: 30)))),
                        const SizedBox(width: 22),
                        PlayingCardTile(card: top, width: 75, height: 106),
                        const SizedBox(width: 17),
                        Column(mainAxisSize: MainAxisSize.min, children: [
                          Text(activeSuit.symbol,
                              style: TextStyle(
                                  color: activeSuit.color, fontSize: 32)),
                          Text(activeSuit.label,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.white70))
                        ])
                      ])),
                  Positioned(
                      left: 0,
                      right: 0,
                      bottom: 18,
                      child: Text(message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12)))
                ]))),
        Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 2),
            child: Row(children: [
              Text('ТВОИ КАРТЫ  ${hands.isEmpty ? 0 : hands[0].length}',
                  style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white60,
                      letterSpacing: 1,
                      fontWeight: FontWeight.bold)),
              const Spacer(),
              if (penalty > 0)
                Text('ШТРАФ +$penalty',
                    style: const TextStyle(
                        color: Color(0xFFFF9F72), fontWeight: FontWeight.bold))
            ])),
        SizedBox(
            height: 118,
            child: hands.isEmpty
                ? const SizedBox()
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    itemCount: hands[0].length,
                    separatorBuilder: (_, __) => const SizedBox(width: 7),
                    itemBuilder: (ctx, i) => GestureDetector(
                        onTap: () => _play(i),
                        child: PlayingCardTile(
                            card: hands[0][i],
                            width: 66,
                            height: 96,
                            disabled: turn != 0 ||
                                (playedThisTurn && !canChain) ||
                                (penalty > 0 && hands[0][i].rank != 7) ||
                                (penalty == 0 && !_legal(hands[0][i])))))),
        Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            child: Row(children: [
              Expanded(
                  child: OutlinedButton(
                      onPressed: !finished &&
                              turn == 0 &&
                              (mustContinueSix
                                  ? !hands[0].any(_legal)
                                  : !drawn && !playedThisTurn)
                          ? _draw
                          : null,
                      style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 47),
                          side: const BorderSide(color: Colors.white24),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14))),
                      child: Text(
                          penalty > 0 ? 'Взять $penalty' : 'Взять карту'))),
              const SizedBox(width: 10),
              Expanded(
                  child: FilledButton(
                      onPressed: finished
                          ? _newRound
                          : turn == 0 && drawn && !mustContinueSix
                              ? _skip
                              : turn == 0 && playedThisTurn && !mustContinueSix
                                  ? _finishMove
                                  : null,
                      style: FilledButton.styleFrom(
                          backgroundColor: mint,
                          foregroundColor: bg,
                          minimumSize: const Size(0, 47),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14))),
                      child: Text(
                          finished
                              ? 'Новый раунд'
                              : drawn
                                  ? 'Пропустить'
                                  : 'Завершить ход',
                          style: const TextStyle(fontWeight: FontWeight.bold))))
            ])),
      ])));

  Widget _playersBar() {
    return SizedBox(
      height: 91,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: List.generate(
            widget.players,
            (i) => Container(
                  width: 86,
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: i == turn ? const Color(0xFF2B3E34) : panel,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                          color: i == turn
                              ? mint.withValues(alpha: .6)
                              : Colors.transparent)),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                            radius: 16,
                            backgroundColor:
                                i == 0 ? mint : const Color(0xFF39464F),
                            child: Icon(
                                i == 0
                                    ? Icons.person
                                    : Icons.smart_toy_outlined,
                                size: 17,
                                color: i == 0 ? bg : Colors.white)),
                        const SizedBox(height: 4),
                        Text(i == 0 ? 'Ты' : 'Игрок $i',
                            style: const TextStyle(
                                fontSize: 10, fontWeight: FontWeight.bold)),
                        Text(
                            '${hands[i].length} карт · ${scores[i] < 0 ? 'вылетел' : '${scores[i]} оч.'}',
                            style: const TextStyle(
                                fontSize: 8, color: Colors.white60)),
                      ]),
                )),
      ),
    );
  }
}

class PlayingCardTile extends StatelessWidget {
  final PlayingCard card;
  final double width, height;
  final bool disabled;
  const PlayingCardTile(
      {super.key,
      required this.card,
      this.width = 70,
      this.height = 100,
      this.disabled = false});
  @override
  Widget build(BuildContext context) => Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
          color: const Color(0xFFFFFCF5),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: Colors.white, width: 1.2),
          boxShadow: const [
            BoxShadow(
                color: Colors.black38, blurRadius: 7, offset: Offset(0, 4))
          ]),
      child: Opacity(
          opacity: disabled ? .48 : 1,
          child: Stack(children: [
            Align(
                alignment: Alignment.topLeft,
                child: Text('${card.face}\n${card.suit.symbol}',
                    style: TextStyle(
                        color: card.suit.color,
                        height: .94,
                        fontSize: width * .22,
                        fontWeight: FontWeight.w800))),
            Center(
                child: Text(card.suit.symbol,
                    style: TextStyle(
                        color: card.suit.color, fontSize: width * .54))),
            Align(
                alignment: Alignment.bottomRight,
                child: RotatedBox(
                    quarterTurns: 2,
                    child: Text('${card.face}\n${card.suit.symbol}',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            color: card.suit.color,
                            height: .94,
                            fontSize: width * .19,
                            fontWeight: FontWeight.w800))))
          ])));
}

Widget coinPill(int value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
        color: const Color(0xFF29352E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: mint.withValues(alpha: .4))),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.monetization_on, color: mint, size: 17),
      const SizedBox(width: 6),
      Text('$value',
          style: const TextStyle(
              color: mint, fontWeight: FontWeight.bold, fontSize: 13))
    ]));
