// Independent exact certificate by adaptive signed-witness discovery.
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <stdexcept>
#include <cstdint>
using Z=__int128_t;
using I=int64_t;
using V=std::array<I,6>;
struct W{I q;V c;};
struct Box{V lo{},hi{};};
Z floor_div(Z x,Z y){if(y<=0)throw std::runtime_error("division");return x/y-(x%y<0);}
Z ceil_div(Z x,Z y){return -floor_div(-x,y);}
I pos(I a){return std::max<I>(0,a);}
void need(bool x,const char* s){if(!x)throw std::runtime_error(s);}
struct Cert{
 I h;int m;V w{};I top,R;std::vector<W> ws;I nodes=0,oracle=0,leaves=0,reps=0;
 Cert(I h_,const std::vector<I>&v):h(h_),m((int)v.size()){need(h>=1&&h<=312&&m>0&&m<=6&&v[0]==1,"prefix");for(int i=0;i<m;i++){w[i]=v[i];if(i)need(w[i]>w[i-1]&&(w[i]-1)/w[i-1]<=313,"increasing and digit bound");need(w[i]<=600000000000LL,"weight bound");}}
 template<class F> void enumerate(int i,Z z,I P,I N,V &e,F& f,bool &done){
  if(done||P<0||N<0||z>Z(P)*w[i]||z<-Z(N)*w[i])return;
  if(i==0){if(-N<=z&&z<=P){e[0]=I(z);f(e,done);}return;}
  Z l=std::max<Z>(-N,ceil_div(z-Z(P)*w[i-1],w[i]));
  Z u=std::min<Z>(P,floor_div(z+Z(N)*w[i-1],w[i]));
  for(Z a=l;a<=u&&!done;a++){e[i]=I(a);enumerate(i-1,z-a*w[i],P-pos(e[i]),N-pos(-e[i]),e,f,done);}
 }
 template<class F> void witnesses(Z x,F f){V e{};bool done=false;for(I q=1;q<=h&&!done&&q*x<=Z(h)*w[m-1];q++){auto g=[&](V const&v,bool &stop){f(q,v,stop);};enumerate(m-1,q*x,h,h-q,e,g,done);}}
 bool forbidden(I x){bool yes=false;witnesses(x,[&](I,V const&,bool&done){yes=true;done=true;});return yes;}
 Z val(V const& d){Z z=0;for(int i=0;i<m;i++)z+=Z(w[i])*d[i];return z;}
 bool valid(V const& d){Z z=0;for(int i=0;i<m-1;i++){z+=Z(w[i])*d[i];if(z>=w[i+1])return false;}return z<=R;}
 // Every stored witness comes from a signed-representation oracle; verify its
 // exact algebraic identity and top-down condition again on insertion.
 void add(I q,V const&e,V const&d){W a{q,{}};for(int i=0;i<m;i++)a.c[i]=e[i]-q*d[i];need(q>=1&&q<=h&&val(a.c)==0&&a.c[m-1]>=-q,"witness invalid");
  for(auto &b:ws){if(a.q==b.q&&a.c==b.c)return;}
  ws.push_back(a);}
 std::pair<I,I> budgets(W const&a,V const&d){I P=0,N=0;for(int i=0;i<m;i++){I e=a.q*d[i]+a.c[i];P+=pos(e);N+=pos(-e);}return {P,N};}
 bool covers(W const&a,Box const&b){auto p=budgets(a,b.hi),n=budgets(a,b.lo);return p.first<=h&&n.second<=h-a.q;}
 // At a valid lower corner obtain all feasible oracle witnesses, not a
 // bounded carry heuristic. Positive budget grows and negative shrinks
 // coordinatewise. We greedily expand one certified lower rectangle.
 void discover(Box const&b){++oracle;witnesses(val(b.lo),[&](I q,V const&e,bool&){if(e[m-1]-q*top>=-q){add(q,e,b.lo);++reps;}});}
 // Choose a lower rectangle extending as much as possible toward the upper
 // corner. The complement is partitioned into at most m-1 disjoint strips.
 bool cover(Box b){++nodes;if(!valid(b.lo)){++leaves;return true;}
  for(auto const&a:ws)if(covers(a,b)){++leaves;return true;}
  bool found=false;for(auto const&a:ws){auto u=budgets(a,b.lo);if(u.first<=h&&u.second<=h-a.q){found=true;break;}}
  if(!found)discover(b);
  for(auto const&a:ws)if(covers(a,b)){++leaves;return true;}
  Box best=b;best.hi=b.lo;Z score=0;bool got=false;
  for(auto const&a:ws){auto p=budgets(a,b.lo);if(p.first>h||p.second>h-a.q)continue;
   // Two independent orders for expansion; soundness uses corner checking.
   for(int rev=0;rev<2;rev++){
    Box c=b;c.hi=b.lo;I slack=h-p.first;
    for(int k=0;k<m-1;k++){int i=rev?m-2-k:k;I e=a.q*b.lo[i]+a.c[i];I cap=std::min<I>(b.hi[i],b.lo[i]+(slack+pos(-e))/a.q);slack-=pos(e+a.q*(cap-b.lo[i]))-pos(e);c.hi[i]=cap;}
    Z volume=1;for(int i=0;i<m-1;i++)volume*=c.hi[i]-c.lo[i]+1;
    if(!got||volume>score){got=true;score=volume;best=c;}
   }
  }
  if(!got)return false;
  // Recheck chosen rectangle independently, then cover disjoint complement.
  need(std::any_of(ws.begin(),ws.end(),[&](W const&a){return covers(a,best);}),"bad rectangle");++leaves;
  for(int j=m-2;j>=0;j--){if(best.hi[j]<b.hi[j]){Box c=b;c.lo[j]=best.hi[j]+1;if(!cover(c))return false;}b.hi[j]=best.hi[j];}
  return true;
 }
 bool layer(I t,I r){need(t>=1&&r>=0&&r<w[m-1],"layer");top=t;R=r;ws.clear();nodes=oracle=leaves=reps=0;Box b;b.lo[m-1]=b.hi[m-1]=t;for(int i=0;i<m-1;i++)b.hi[i]=(w[i+1]-1)/w[i];bool ok=cover(b);std::cout<<"layer "<<h<<' '<<m<<' '<<t<<' '<<r<<" nodes="<<nodes<<" oracle="<<oracle<<" witnesses="<<ws.size()<<" leaves="<<leaves<<" reps="<<reps<<" ok="<<ok<<std::endl;return ok;}
 void certify(I x){need(x>w[m-1]&&x<=(h+1)*w[m-1],"target");need(!forbidden(x),"inadmissible target");I t=x/w[m-1],r=x%w[m-1];if(t>1)need(layer(t-1,w[m-1]-1),"uncovered previous layer");if(r)need(layer(t,r-1),"uncovered target layer");}
};
int main(){I prev=0;for(auto h:{311,312}){std::vector<I> w=h==311?std::vector<I>{1,312,97033,15185664,3148494648,520768198705,62232351390997LL}:std::vector<I>{1,313,97657,15283477,3184057709,529508359361,61641902683550LL};for(size_t m=1;m<w.size();m++)Cert(h,{w.begin(),w.begin()+m}).certify(w[m]);std::cout<<"PASS prefix h="<<h<<std::endl;if(h==311)prev=w.back();else need(prev-w.back()==590448707447LL,"reversal");}std::cout<<"PASS exact reversal 590448707447"<<std::endl;}
