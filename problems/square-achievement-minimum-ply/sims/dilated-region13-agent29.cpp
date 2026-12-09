// Agent29: every spacing, 9/10/11 coarse-grid upper; placement and information lower.
// C++20. Pinned exact checker supplies finite tactics and weak minimax.
#define main prior_exact_main
#include "asymmetric-region13-exact-agent29.cpp"
#undef main
#include <map>

template<int R> struct Dilated{
 static constexpr int N=R*R;
 Game<R> g;
 struct State{int outside;U hazard;vector<int> next;};
 struct Entry{U x=0,o=0;int sid=-1;unsigned char r=0,ans=0;};
 vector<State> states;vector<int> ones,twos;vector<Entry> tt;
 U P=embed(R,0,(R-9)/2,(R-9)/2);uint64_t nodes=0,hits=0;
 Dilated():tt(size_t(1)<<22){
  states.push_back({0,0,{}});map<U,int> seen;
  auto get2=[&](U u){auto it=seen.find(u);if(it!=seen.end())return it->second;int id=states.size();states.push_back({2,u,{}});twos.push_back(id);seen[u]=id;return id;};
  auto get1=[&](U p,vector<U> pairs){State s{1,0,{get2(0)}};for(U u=p;u;u&=u-1)s.next.push_back(get2(bit(idx(u))));for(U u:pairs)s.next.push_back(get2(u));sort(s.next.begin(),s.next.end());s.next.erase(unique(s.next.begin(),s.next.end()),s.next.end());ones.push_back(states.size());states.push_back(move(s));};
  vector<U> profiles={0};
  for(int r=0;r<R;r++){U a=0,b=0;for(int c=0;c<R;c++){a|=bit(r*R+c);b|=bit(c*R+r);}profiles.push_back(a);profiles.push_back(b);}
  for(int k=-(R-1);k<=R-1;k++){U a=0,b=0;for(int r=0;r<R;r++)for(int c=0;c<R;c++){if(r-c==k)a|=bit(r*R+c);if(r+c==k+R-1)b|=bit(r*R+c);}profiles.push_back(a);profiles.push_back(b);}
  for(U p:profiles)get1(p,{});
  // Half-grid p=(a/2,b/2), in [-1/2,R-1/2]^2, not both even.
  for(int a=-1;a<=2*R-1;a++)for(int b=-1;b<=2*R-1;b++)if(a%2||b%2){U p=0;vector<U> v;
   for(int r=0;r<R;r++)for(int c=0;c<R;c++){int dr=2*r-a,dc=2*c-b;if(!dr||!dc||abs(dr)==abs(dc))p|=bit(r*R+c);}
   for(int r=0;r<R;r++)for(int c=0;c<R;c++)if(p&bit(r*R+c))for(int j=r*R+c+1;j<N;j++)if(p&bit(j)){int rr=j/R,cc=j%R;if((r==rr&&c+cc==b)||(c==cc&&r+rr==a))v.push_back(bit(r*R+c)|bit(j));}
   get1(p,v);
  }
  states[0].next=ones;size_t transitions=0;for(int i:ones)transitions+=states[i].next.size();cout<<"R="<<R<<" one="<<ones.size()<<" two="<<twos.size()<<" transitions="<<transitions<<endl;
 }
 bool win(U x,U o,int r,int sid){++nodes;auto& s=states[sid];auto tx=g.tactics(x,o);if(r<=0)return false;if(tx.win&P)return true;if(r==1||s.hazard&o)return false;auto to=g.tactics(o,x);U co=to.win;if(co&&!single(co))return false;
  W h=(g.hash(x,o,r)^mix(sid*8+r))&(tt.size()-1);auto&e=tt[h];if(e.x==x&&e.o==o&&e.sid==sid&&e.r==r){++hits;return e.ans;}
  auto finish=[&](bool v){tt[h]={x,o,sid,(unsigned char)r,(unsigned char)v};return v;};U legal=P&~(x|o);if(co)legal&=co;U qm=0;
  for(int c:g.order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(t&~P)continue;if(t&&!single(t))return finish(true);if(!t)qm|=bit(c);}
  if(r==2)return finish(false);
  for(int c:g.order)if(legal&bit(c)){U t=tx.next[c]|tx.win;if(!(t&~P)&&single(t)&&win(x|bit(c),o|t,r-1,sid))return finish(true);}
  if(s.outside>=2)return finish(false);
  for(int c:g.order)if(qm&bit(c)){U xx=x|bit(c);auto nx=g.tactics(xx,o);bool ok=true;for(int pass=0;pass<3&&ok;++pass)for(int d:g.order)if(!((xx|o)&bit(d))){int p=to.next[d]?0:nx.next[d]?1:2;if(p==pass&&!win(xx,o|bit(d),r-1,sid)){ok=false;break;}}
   if(ok)for(int k:s.next)if(!win(xx,o,r-1,k)){ok=false;break;}if(ok)return finish(true);
  }return finish(false);
 }
 bool root(){int a=(4+(R-9)/2)*R+4+(R-9)/2;assert(P&bit(a));for(int o:g.order)if(o!=a&&!win(bit(a),bit(o),6,0)){cout<<"FAIL inner "<<o<<endl;return false;}for(int sid:ones)if(!win(bit(a),0,6,sid)){cout<<"FAIL outer "<<sid<<endl;return false;}cout<<"PASS region="<<pc(P)<<" inner="<<N-1<<" outer="<<ones.size()<<" nodes="<<nodes<<" hits="<<hits<<endl;return true;}
};
void placement(){Game<11> g;assert(g.root(60,embed(11,0,1,1),true));for(int s:{0,2,4,6}){int o=(s&4)?47:51;assert(!g.branch(49,o,embed(11,s,0,1),false));}cout<<"B11 center strong PASS, four edge orientations weak FAIL"<<endl;}
void hidden(){Game<9> g;for(int a=0;a<2;a++){U P=0;if(a)P=embed(9,0);else for(int i=0;i<9;i++)for(int j=0;j<9;j++)if((i>=2&&i<=6&&j>=2&&j<=6)||((i==0||i==8)&&j>=2&&j<=6&&j%2==0)||((j==0||j==8)&&i>=2&&i<=6&&i%2==0))P|=bit(i*9+j);g.P=P;g.strong=false;int count=0;for(int c:g.order)if((P&bit(c))&&c!=40){bool ok=true;++g.gen;for(int o:g.order)if(!(P&bit(o))&&ok)for(int d:g.order)if(d!=c&&d!=40&&d!=o&&!g.win(bit(40)|bit(c),bit(o)|bit(d),5)){ok=false;break;}assert(!ok);count++;}assert(count==pc(P)-1);cout<<"B9 P="<<pc(P)<<" hidden-first X2 choices excluded="<<count<<endl;}}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;if(!mode||mode==1){placement();hidden();}if(!mode||mode==9){Dilated<9> g;assert(g.root());}if(!mode||mode==10){Dilated<10> g;assert(g.root());}if(!mode||mode==11){Dilated<11> g;assert(g.root());}}
