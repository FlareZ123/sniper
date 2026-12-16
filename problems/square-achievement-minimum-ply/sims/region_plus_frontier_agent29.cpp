// Agent29 exact literal-plus and region frontier checker, 2026-12-04.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=__uint128_t;
U bit(int i){return U(1)<<i;}
int pc(U x){return std::popcount(uint64_t(x))+std::popcount(uint64_t(x>>64));}
int idx(U x){return uint64_t(x)?std::countr_zero(uint64_t(x)):64+std::countr_zero(uint64_t(x>>64));}
struct Key{U x,o; bool operator==(const Key&)const=default;};
struct Hash{size_t operator()(Key k)const {
    uint64_t a=uint64_t(k.x)^(uint64_t(k.x>>64)*0x9e3779b97f4a7c15ULL);
    uint64_t b=uint64_t(k.o)^(uint64_t(k.o>>64)*0x9e3779b97f4a7c15ULL);
    return std::hash<uint64_t>{}(a^(b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2)));
}};
using Cache=std::unordered_map<Key,bool,Hash>;
template<int R> struct Game{
    const int h;const U A;const bool outer;
    static constexpr int N=R*R;
    static constexpr U F=(U(1)<<N)-1;
    struct Plus{U center,arms;};
    std::vector<U> sq,pair;std::vector<Plus> pl;
    Cache memo;std::array<Cache,5> pmemo;
    Game(int H,U allowed=F,bool exterior=false):h(H),A(allowed),outer(exterior){
        for(int d=1;d<R;d++)for(int i=0;i+d<R;i++)for(int j=0;j+d<R;j++)
            sq.push_back(bit(R*i+j)|bit(R*(i+d)+j)|bit(R*i+j+d)|bit(R*(i+d)+j+d));
        for(int d=1;d<R;d++)for(int i=0;i+d<2*R-1;i++)for(int j=0;j+d<2*R-1;j++){
            U z=0;for(int a:{i,i+d})for(int b:{j,j+d})if(a<R&&b<R)z|=bit(R*a+b);
            if(pc(z)==2)pair.push_back(z);
        }
        std::sort(pair.begin(),pair.end());pair.erase(std::unique(pair.begin(),pair.end()),pair.end());
        for(int d=1;2*d<R;d++)for(int i=d;i+d<R;i++)for(int j=d;j+d<R;j++){
            U box=0;for(int a:{i-d,i,i+d})for(int b:{j-d,j,j+d})box|=bit(R*a+b);
            if(!(box&~A))pl.push_back({bit(R*i+j),bit(R*(i-d)+j)|bit(R*(i+d)+j)|bit(R*i+j-d)|bit(R*i+j+d)});
        }
    }
    U completions(U x,U o)const {
        U t=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)t|=s&~x;return t;
    }
    bool won(U o)const{for(U s:sq)if((s&o)==s)return true;return false;}
    bool outside_safe(U o)const{if(outer)for(U p:pair)if((p&o)==p)return false;return true;}
    // Reachable calls have no outstanding X completion because O blocked.
    bool pure(U x,U o){
        int r=h-pc(x);if(r<=0||won(o))return false;
        if(completions(x,o)&A)return true;
        if(r<=1||!outside_safe(o))return false;
        Key k{x,o};if(auto i=memo.find(k);i!=memo.end())return i->second;
        U t=completions(o,x);bool yes=false;
        if(pc(t)<=1&&!(t&~A)){
            std::array<U,N> by{};
            for(U s:sq)if(!(s&o)&&pc(s&x)==2){
                U z=s&~x,v=z&-z,w=z^v;by[idx(v)]|=w;by[idx(w)]|=v;
            }
            U cand=A&~(x|o);if(t)cand&=t;
            for(;cand;cand&=cand-1){
                int j=idx(cand);U m=by[j];
                if(m&&!(m&~A)&&(pc(m)>1||pure(x|bit(j),o|m))){yes=true;break;}
            }
        }
        memo.emplace(k,yes);return yes;
    }
    bool root(int a){
        if(!(A&bit(a)))return false;
        for(U m=F&~bit(a);m;m&=m-1){
            U o=m&-m;bool yes=false;
            for(U z=A&~(bit(a)|o);z;z&=z-1){
                U x=bit(a)|(z&-z);bool ok=true;
                for(U q=F&~(x|o);q;q&=q-1)if(!pure(x,o|(q&-q))){ok=false;break;}
                if(ok){yes=true;break;}
            }
            if(!yes)return false;
        }
        return true;
    }
    U force(U x,U o,U z){
        if(!(A&z)||((x|o)&z)||won(o)||!outside_safe(o)||h-pc(x)<2)return 0;
        U tx=completions(x|z,o);
        if(completions(o,x|z)||(tx&~A))return 0;
        return tx;
    }
    bool arms(U x,U o,U missing){
        for(U m=missing;m;m&=m-1){
            U z=m&-m,t=force(x,o,z);
            if(pc(t)>=2)return true;
            if(t&&arms(x|z,o|t,missing^z))return true;
        }
        return false;
    }
    bool plus(U x,U o,int d){
        if(h-pc(x)<2||won(o)||!outside_safe(o))return false;
        Key k{x,o};auto& c=pmemo[d];if(auto i=c.find(k);i!=c.end())return i->second;
        bool yes=false;
        if(!completions(o,x))for(auto p:pl)
            if((p.center&x)&&!(p.arms&o)&&arms(x,o,p.arms&~x)){yes=true;break;}
        if(!yes&&d)for(U m=A&~(x|o);m;m&=m-1){
            U z=m&-m,t=force(x,o,z);
            if(pc(t)==1&&plus(x|z,o|t,d-1)){yes=true;break;}
        }
        c.emplace(k,yes);return yes;
    }
};

template<int R> void exterior(Game<R>& g,int a){
 // "down" opening at (a,a); translate the two analytic lines.
 for(int tr=0;tr<2;tr++)for(int w=0;w<2;w++){
  auto c=[&](int i,int j){i+=a-2;j+=a-2;return tr?R*j+i:R*i+j;};
  U x=bit(c(2,2))|bit(c(3,2)),o=0;assert(!(x&~g.A));
  int moves[2][3]={{c(3,1),c(4,2),c(3,3)},{c(2,1),c(2,3),c(1,2)}};
  int blocks[2][2]={{c(2,1),c(4,1)},{c(3,1),c(3,3)}};
  U fork[2]={bit(c(2,3))|bit(c(4,3)),bit(c(1,1))|bit(c(1,3))};
  for(int j=0;j<3;j++){
   U z=bit(moves[w][j]);assert((g.A&z)&&!(z&(x|o)));x|=z;
   U t=g.completions(x,o);assert(!(t&~g.A)&&!g.completions(o,x));
   if(j<2){assert(t==bit(blocks[w][j]));o|=t;}else assert(t==fork[w]);
  }
 }
}
void upper9(U P){
 Game<9> in(8,P),out(8,P,true);int inner=0,single=0;
 std::array<int,5> it{},ot{};
 auto test=[&](Game<9>& g,U x,U o,std::array<int,5>& ct){
  for(int d=0;d<=4;d++)if(g.plus(x,o,d)){ct[d]++;return true;}
  return false;
 };
 for(int a=-1;a<81;a++)if(a!=40){
  int b=49;
  if(a>=0){int x=a/9-4,y=a%9-4;b=40+(abs(x)>=abs(y)?(x>0?-9:9):(y>0?-1:1));}
  assert(b!=a&&b!=40&&(P&bit(b)));U x=bit(40)|bit(b);
  if(a>=0){assert(test(out,x,bit(a),ot));single++;}
  for(int q=0;q<81;q++)if(q!=a&&q!=b&&q!=40){
   if(a<0){assert(test(out,x,bit(q),ot));single++;}
   else {assert(test(in,x,bit(a)|bit(q),it));inner++;}
  }
 }
 assert(inner==6240&&single==159&&out.pair.size()==240);
 assert((it==std::array<int,5>{5896,292,16,20,16}));
 assert((ot==std::array<int,5>{155,3,1,0,0}));exterior(in,4);
 std::cout<<"uniform9 P="<<pc(P)<<" inner="<<inner<<" single="<<single<<" tempo counts";
 for(int n:it)std::cout<<" "<<n;
 std::cout<<" /";for(int n:ot)std::cout<<" "<<n;
 std::cout<<"\n";
}

U p6(){
 U p=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)p|=bit(6*i+j);
 for(int i:{0,2,4})p|=bit(6*i+5)|bit(30+i);
 return p;
}
void census6(){
 for(int h:{9,10})for(U P:{p6(),Game<6>::F}){
  Game<6> in(h,P);int maxsafe=-1;
  std::vector<std::pair<int,int>> best;
  for(int a=0;a<36;a++)if(P&bit(a))for(int b=a+1;b<36;b++)if(P&bit(b)){
   U x=bit(a)|bit(b),bad=0;
   for(int o=0;o<36;o++)if(o!=a&&o!=b&&!(bad&bit(o)))
    for(int q=0;q<36;q++)if(q!=a&&q!=b&&q!=o)
     if(!in.plus(x,bit(o)|bit(q),3))bad|=bit(o)|bit(q);
   int safe=34-pc(bad);
   if(safe>maxsafe){maxsafe=safe;best.clear();}
   if(safe==maxsafe)best.push_back({a,b});
  }
  std::vector<std::pair<int,int>> expected={{14,15},{14,20}};
  if(pc(P)==36){expected.push_back({15,21});expected.push_back({20,21});}
  assert(maxsafe==28&&best==expected);
  std::cout<<"literal6 h="<<h<<" region="<<pc(P)<<" maxsafe="<<maxsafe<<" optimum pairs="<<best.size()<<"\n";
 }
}
U p7(){return Game<7>::F^bit(0)^bit(6)^bit(42)^bit(48);}
int opening7(int z,int mode){
 if(z<0)return mode==0?25:31;
 int a=z/7-3,b=z%7-3;
 if(mode==0){
   if(z==8||z==10||z==11||z==31||z==32||z==39)return 17;
   if(z==17||z==38)return 31;
   if(z==18||z==22||z==25||z==36)return 23;
   return 25;
 }
 int sign=std::max(std::abs(a),std::abs(b))==2?1:-1;
 if(std::abs(a)>=std::abs(b))return 24+7*(a>0?sign:-sign);
 return 24+(b>0?sign:-sign);
}
void pure7(){
 U P=p7();Game<7> in(8,P),out(8,P,true);assert(out.pair.size()==112&&in.pl.size()==26);
 for(int mode=0;mode<2;mode++){
   int inside=0,single=0;
   for(int a=-1;a<49;a++)if(a!=24){
    int b=opening7(a,mode);assert(b!=a&&b!=24&&(P&bit(b)));U x=bit(24)|bit(b);
    if(a>=0){assert(out.pure(x,bit(a)));single++;}
    for(int q=0;q<49;q++)if(q!=a&&q!=b&&q!=24){
      if(a<0){assert(out.pure(x,bit(q)));single++;}else{assert(in.pure(x,bit(a)|bit(q)));inside++;}
    }
   }
   assert(inside==2208&&single==95);
   std::cout<<"pure7 upper mode="<<mode<<" inner="<<inside<<" single="<<single<<"\n";
 }
 exterior(in,3);
 int win=0;
 for(int i=0;i<=3;i++)for(int j=i;j<=3;j++){Game<7> g(8);if(g.root(7*i+j)){assert(i==3&&j==3);win++;}}
 assert(win==1);U mandatory=bit(24);
 for(int j=0;j<49;j++)if(j!=24){Game<7> g(8,Game<7>::F^bit(j));if(!g.root(24))mandatory|=bit(j);}
 assert(mandatory==P);
 std::cout<<"pure7 mandatory="<<pc(mandatory)<<" mask="<<uint64_t(mandatory)<<"\n";
}
template<int R> bool plusroot(Game<R>& g,int a,int d=4){
 if(!(g.A&bit(a)))return false;
 for(int o=0;o<R*R;o++)if(o!=a){
  bool yes=false;
  for(U moves=g.A&~(bit(a)|bit(o));moves;moves&=moves-1){
   U b=moves&-moves,x=bit(a)|b;bool ok=true;
   for(U q=Game<R>::F&~(x|bit(o));q;q&=q-1)if(!g.plus(x,bit(o)|(q&-q),d)){ok=false;break;}
   if(ok){yes=true;break;}
  }
  if(!yes)return false;
 }
 return true;
}
template<int R> void plus15exact(){
 int wins=0;Game<R> g(8);
 for(int i=0;i<=(R-1)/2;i++)for(int j=i;j<=(R-1)/2;j++){
  if(plusroot(g,R*i+j)){
   assert(R==9&&i==4&&j==4);wins++;
  }
 }
 assert(wins==(R==9?1:0));
 std::cout<<"literal-plus15 R="<<R<<" winning opening orbits="<<wins<<"\n";
 if constexpr(R==9){
   Game<9> h(8);
   assert(!plusroot(h,40,3));
   std::cout<<"literal-plus15 R=9 tempo<=3 fails at sole possible opening\n";
 }
}
U orbit9(int i,int j){
 U p=0;for(int a:{i,8-i})for(int b:{j,8-j})p|=bit(9*a+b)|bit(9*b+a);return p;
}
U p9(){
 U p=0;for(int i=0;i<9;i++)for(int j=0;j<9;j++)
 if((i==0||i==8)?(j>=2&&j<=6&&j%2==0):((i%2==0)||(j>=1&&j<=7)))p|=bit(9*i+j);
 return p;
}
void lower9(){
 U mandatory=bit(40);int omissions=0;
 for(int i=0;i<=4;i++)for(int j=i;j<=4;j++)if(i!=4||j!=4){
   Game<9> g(8,Game<9>::F^bit(9*i+j));
   bool w=plusroot(g,40);++omissions;
   assert(w==(i==0&&(j==0||j==1||j==3)));
   if(!w)mandatory|=orbit9(i,j);
 }
 assert(omissions==14&&mandatory==p9()&&pc(mandatory)==61);
 Game<9> g(8,mandatory);assert(plusroot(g,40));
 std::cout<<"literal9 mandatory="<<pc(mandatory)<<" omissions="<<omissions<<" unique region\n";
}
int main(){std::cout<<std::unitbuf;census6();pure7();plus15exact<7>();plus15exact<8>();plus15exact<9>();lower9();upper9(p9());}
