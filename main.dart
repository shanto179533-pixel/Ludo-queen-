import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const LudoQueenApp());

const colors = [Color(0xFFE94B55), Color(0xFF36A875), Color(0xFFE9B83F), Color(0xFF4D83D4)];
const names = ['লাল', 'সবুজ', 'হলুদ', 'নীল'];
const safeCells = {0, 8, 13, 21, 26, 34, 39, 47};
const route = <Offset>[
  Offset(6,1),Offset(6,2),Offset(6,3),Offset(6,4),Offset(6,5),
  Offset(5,6),Offset(4,6),Offset(3,6),Offset(2,6),Offset(1,6),Offset(0,6),
  Offset(0,7),Offset(0,8),Offset(1,8),Offset(2,8),Offset(3,8),Offset(4,8),Offset(5,8),
  Offset(6,9),Offset(6,10),Offset(6,11),Offset(6,12),Offset(6,13),Offset(6,14),
  Offset(7,14),Offset(8,14),Offset(8,13),Offset(8,12),Offset(8,11),Offset(8,10),Offset(8,9),
  Offset(9,8),Offset(10,8),Offset(11,8),Offset(12,8),Offset(13,8),Offset(14,8),
  Offset(14,7),Offset(14,6),Offset(13,6),Offset(12,6),Offset(11,6),Offset(10,6),Offset(9,6),
  Offset(8,5),Offset(8,4),Offset(8,3),Offset(8,2),Offset(8,1),Offset(8,0),
  Offset(7,0),Offset(6,0)
];

class Token {
  int progress = -1; // -1 is home; 0..50 main route; 51..56 home stretch
  bool get finished => progress == 56;
}

class LudoQueenApp extends StatelessWidget {
  const LudoQueenApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'LUDO QUEEN',
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8055D8), brightness: Brightness.dark), fontFamily: 'Roboto'),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int players = 4;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft,end: Alignment.bottomRight,colors:[Color(0xFF17152B),Color(0xFF30204C),Color(0xFF101A31)])),
      child: SafeArea(child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: 28),
          const Text('👑',textAlign: TextAlign.center,style: TextStyle(fontSize:58)),
          const Text('LUDO QUEEN',textAlign: TextAlign.center,style: TextStyle(fontSize:34,fontWeight:FontWeight.w900,letterSpacing:2,color:Color(0xFFFFD36B))),
          const Text('ROLL • PLAY • ENJOY',textAlign: TextAlign.center,style: TextStyle(letterSpacing:3,color:Colors.white70)),
          const SizedBox(height:36),
          _menuCard('🎲','Classic Ludo','পাস-অ্যান্ড-প্লে • একই ফোনে',() => Navigator.push(context,MaterialPageRoute(builder:(_)=>GamePage(playerCount:players)))),
          const SizedBox(height:14),
          const _menuCardDisabled('🌐','Online Multiplayer','পরবর্তী সংস্করণে অনলাইন রুম ও ম্যাচমেকিং'),
          const SizedBox(height:14),
          const _menuCardDisabled('🏆','Leaderboard','অনলাইন সার্ভার যুক্ত হলে চালু হবে'),
          const Spacer(),
          const Text('VIRTUAL COINS • NO CASH VALUE',textAlign:TextAlign.center,style:TextStyle(color:Color(0xFFFFD36B),fontSize:11,letterSpacing:1.2)),
          const SizedBox(height:12),
          const Text('খেলোয়াড় সংখ্যা',textAlign:TextAlign.center,style:TextStyle(color:Colors.white70)),
          const SizedBox(height:8),
          SegmentedButton<int>(segments: const [ButtonSegment(value:2,label:Text('২ জন')),ButtonSegment(value:3,label:Text('৩ জন')),ButtonSegment(value:4,label:Text('৪ জন'))],selected:{players},onSelectionChanged:(s)=>setState(()=>players=s.first)),
        ]),
      )),
    ),
  );
  Widget _menuCard(String emoji,String title,String subtitle,VoidCallback onTap)=>Card(color:Colors.white.withOpacity(.10),child:ListTile(leading:Text(emoji,style:const TextStyle(fontSize:30)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(subtitle),trailing:const Icon(Icons.chevron_right),onTap:onTap));
}

class _menuCardDisabled extends StatelessWidget {
  final String emoji,title,subtitle;
  const _menuCardDisabled(this.emoji,this.title,this.subtitle);
  @override
  Widget build(BuildContext context)=>Card(color:Colors.white.withOpacity(.05),child:ListTile(leading:Text(emoji,style:const TextStyle(fontSize:30)),title:Text(title),subtitle:Text(subtitle),trailing:const Icon(Icons.lock_outline,color:Colors.white38)));
}

class GamePage extends StatefulWidget {
  final int playerCount;
  const GamePage({super.key,required this.playerCount});
  @override
  State<GamePage> createState()=>_GamePageState();
}

class _GamePageState extends State<GamePage> {
  late List<List<Token>> tokens;
  int turn=0, dice=0;
  bool rolled=false;
  String message='ডাইস রোল করো। ৬ পেলে গুটি ঘর থেকে বের হবে।';
  bool gameOver=false;
  final random=Random();

  @override
  void initState(){super.initState();tokens=List.generate(4,(_)=>List.generate(4,(_)=>Token()));}

  int get activeColor => turn % widget.playerCount;
  int globalPosition(int player,int progress) => (player*13+progress)%52;

  void rollDice(){
    if(rolled||gameOver)return;
    setState((){
      dice=random.nextInt(6)+1; rolled=true;
      final movable=tokens[activeColor].any((t)=>t.progress<56 && ((t.progress==-1&&dice==6)||(t.progress>=0&&t.progress+dice<=56)));
      message=movable?'${names[activeColor]} পেয়েছে $dice। একটি গুটি বেছে নাও.':'${names[activeColor]} পেয়েছে $dice। চাল নেই।';
      if(!movable){rolled=false; if(dice!=6)_nextTurn();}
    });
  }

  void moveToken(int index){
    if(!rolled||gameOver)return;
    final token=tokens[activeColor][index];
    if(token.finished || (token.progress==-1&&dice!=6) || (token.progress>=0&&token.progress+dice>56))return;
    setState((){
      if(token.progress==-1){token.progress=0;}else{token.progress+=dice;}
      if(token.progress<51){
        final pos=globalPosition(activeColor,token.progress);
        if(!safeCells.contains(pos)){
          for(int p=0;p<widget.playerCount;p++){
            if(p==activeColor)continue;
            for(final enemy in tokens[p]){
              if(enemy.progress>=0&&enemy.progress<51&&globalPosition(p,enemy.progress)==pos){enemy.progress=-1;}
            }
          }
        }
      }
      final won=tokens[activeColor].every((t)=>t.finished);
      if(won){gameOver=true;message='🎉 ${names[activeColor]} জিতেছে!';}
      else if(dice==6){message='৬ পেয়েছো! আবার ডাইস রোল করতে পারো।';rolled=false;}
      else{_nextTurn();}
    });
  }

  void _nextTurn(){turn=(turn+1)%widget.playerCount;dice=0;rolled=false;}

  Offset _tokenPoint(int player,int index,Token t){
    if(t.progress==-1){
      final homes=[const Offset(2,2),const Offset(11,2),const Offset(11,11),const Offset(2,11)];
      final offsets=[const Offset(-.65,-.65),const Offset(.65,-.65),const Offset(-.65,.65),const Offset(.65,.65)];
      return homes[player]+offsets[index];
    }
    if(t.progress>=51){
      final centers=[const Offset(7,3),const Offset(11,7),const Offset(7,11),const Offset(3,7)];
      final end=[const Offset(7,7),const Offset(7,7),const Offset(7,7),const Offset(7,7)][player];
      final start=centers[player];
      final k=t.progress-50;
      return Offset(start.dx+(end.dx-start.dx)*k/6,start.dy+(end.dy-start.dy)*k/6);
    }
    final p=route[(globalPosition(player,t.progress)+0)%52];
    return p;
  }

  @override
  Widget build(BuildContext context){
    final done=tokens[activeColor].where((t)=>t.finished).length;
    return Scaffold(
      appBar:AppBar(title:const Text('👑 LUDO QUEEN'),backgroundColor:const Color(0xFF211A35)),
      body:Container(decoration:const BoxDecoration(gradient:LinearGradient(colors:[Color(0xFF17152B),Color(0xFF292044)])),child:SafeArea(child:Column(children:[
        Padding(padding:const EdgeInsets.fromLTRB(12,12,12,4),child:Row(mainAxisAlignment:MainAxisAlignment.spaceAround,children:List.generate(widget.playerCount,(p)=>_playerChip(p)))),
        Expanded(child:Center(child:AspectRatio(aspectRatio:1,child:Padding(padding:const EdgeInsets.all(10),child:CustomPaint(painter:BoardPainter(tokens:tokens,players:widget.playerCount,route:route,globalPosition:globalPosition,tokenPoint:_tokenPoint,active:activeColor),child:LayoutBuilder(builder:(context,c)=>Stack(children:[
          for(int p=0;p<widget.playerCount;p++) for(int i=0;i<4;i++)
            Positioned(left:(_tokenPoint(p,i,tokens[p][i]).dx+0.5)*c.maxWidth/15-17,top:(_tokenPoint(p,i,tokens[p][i]).dy+0.5)*c.maxHeight/15-17,child:GestureDetector(onTap:()=>p==activeColor?moveToken(i):null,child:Container(width:34,height:34,decoration:BoxDecoration(color:colors[p],shape:BoxShape.circle,border:Border.all(color:Colors.white,width:2),boxShadow:[const BoxShadow(color:Colors.black54,blurRadius:4,offset:Offset(1,2))]),child:Center(child:Text('${i+1}',style:const TextStyle(fontSize:11,fontWeight:FontWeight.bold,color:Colors.white)))))),
        ]))))))),
        Padding(padding:const EdgeInsets.fromLTRB(16,0,16,16),child:Column(children:[
          Text(message,textAlign:TextAlign.center,style:const TextStyle(fontWeight:FontWeight.w600)),
          const SizedBox(height:10),
          Row(mainAxisAlignment:MainAxisAlignment.center,children:[
            Container(width:62,height:62,decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(14),boxShadow:[const BoxShadow(color:Colors.black38,blurRadius:8)]),child:Center(child:Text(dice==0?'🎲':['','⚀','⚁','⚂','⚃','⚄','⚅'][dice],style:const TextStyle(fontSize:36,color:Colors.black)))),
            const SizedBox(width:16),
            FilledButton.icon(onPressed:rolled||gameOver?null:rollDice,icon:const Icon(Icons.casino),label:const Text('ডাইস রোল')),
            const SizedBox(width:8),
            IconButton(onPressed:()=>setState(()=>_reset()),icon:const Icon(Icons.refresh),tooltip:'Restart'),
          ]),
          const SizedBox(height:5),Text('${names[activeColor]} • ঘরে পৌঁছেছে $done/4',style:const TextStyle(color:Colors.white70,fontSize:12)),
        ]))
      ]))),
    );
  }

  Widget _playerChip(int p)=>Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:6),decoration:BoxDecoration(color:colors[p].withOpacity(.22),borderRadius:BorderRadius.circular(20),border:Border.all(color:colors[p],width:activeColor==p?2:1)),child:Text(names[p],style:TextStyle(color:colors[p],fontWeight:FontWeight.bold,fontSize:12)));
  void _reset(){tokens=List.generate(4,(_)=>List.generate(4,(_)=>Token()));turn=0;dice=0;rolled=false;gameOver=false;message='ডাইস রোল করো। ৬ পেলে গুটি ঘর থেকে বের হবে।';}
}

class BoardPainter extends CustomPainter{
  final List<List<Token>> tokens;final int players;final List<Offset> route;
  final int Function(int,int) globalPosition;final Offset Function(int,int,Token) tokenPoint;final int active;
  BoardPainter({required this.tokens,required this.players,required this.route,required this.globalPosition,required this.tokenPoint,required this.active});
  @override
  void paint(Canvas canvas,Size size){
    final cell=size.width/15;
    final bg=Paint()..color=const Color(0xFFFFF8E9);
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero&size,const Radius.circular(12)),bg);
    final border=Paint()..color=const Color(0xFFD8B65D)..style=PaintingStyle.stroke..strokeWidth=5;
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero&size,const Radius.circular(12)),border);
    final homes=[Rect.fromLTWH(cell*.4,cell*.4,cell*5.2,cell*5.2),Rect.fromLTWH(cell*9.4,cell*.4,cell*5.2,cell*5.2),Rect.fromLTWH(cell*9.4,cell*9.4,cell*5.2,cell*5.2),Rect.fromLTWH(cell*.4,cell*9.4,cell*5.2,cell*5.2)];
    for(int p=0;p<4;p++){
      final r=homes[p];canvas.drawRRect(RRect.fromRectAndRadius(r,const Radius.circular(10)),Paint()..color=colors[p]);
      final inner=r.deflate(cell*.85);canvas.drawRRect(RRect.fromRectAndRadius(inner,const Radius.circular(8)),Paint()..color=Colors.white);
      for(int j=0;j<4;j++){
        final dx=inner.left+(j%2==0?inner.width*.32:inner.width*.68);
        final dy=inner.top+(j<2?inner.height*.32:inner.height*.68);
        canvas.drawCircle(Offset(dx,dy),cell*.28,Paint()..color=colors[p].withOpacity(.22));
      }
    }
    for(int i=0;i<route.length;i++){
      final o=route[i];final rect=Rect.fromLTWH(o.dx*cell,o.dy*cell,cell,cell);
      canvas.drawRect(rect,Paint()..color=Colors.white);
      canvas.drawRect(rect,Paint()..color=Colors.black12..style=PaintingStyle.stroke..strokeWidth=.5);
      if(safeCells.contains(i))canvas.drawCircle(rect.center,cell*.13,Paint()..color=const Color(0xFFD6AE50));
    }
    final center=Path()..moveTo(cell*6,cell*6)..lineTo(cell*9,cell*6)..lineTo(cell*9,cell*9)..lineTo(cell*6,cell*9)..close();
    canvas.drawPath(center,Paint()..color=const Color(0xFFFFE7A5));
    final triangles=[
      [Offset(6*cell,6*cell),Offset(9*cell,6*cell),Offset(7.5*cell,7.5*cell)],
      [Offset(9*cell,6*cell),Offset(9*cell,9*cell),Offset(7.5*cell,7.5*cell)],
      [Offset(9*cell,9*cell),Offset(6*cell,9*cell),Offset(7.5*cell,7.5*cell)],
      [Offset(6*cell,9*cell),Offset(6*cell,6*cell),Offset(7.5*cell,7.5*cell)]
    ];
    for(int p=0;p<4;p++){final path=Path()..moveTo(triangles[p][0].dx,triangles[p][0].dy)..lineTo(triangles[p][1].dx,triangles[p][1].dy)..lineTo(triangles[p][2].dx,triangles[p][2].dy)..close();canvas.drawPath(path,Paint()..color=colors[p]);}
  }
  @override
  bool shouldRepaint(covariant BoardPainter old)=>true;
}
