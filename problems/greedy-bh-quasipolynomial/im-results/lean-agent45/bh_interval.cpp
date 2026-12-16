// Independent certificate generator for greedy B_h strict monotonicity.
// Direct shifted interval representation, no precomputed carry witnesses.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using I=int64_t;
constexpr int MAX=8;
using A=array<I,MAX>;
I fl(I x,I y){assert(y>0);I q=x/y,r=x%y;return q-(r<0);}
I ce(I x,I y){return -fl(-x,y);}
I pos(I x){return max(I(0),x);}
struct Solver{
 int n,h; A w{},a{},b{},delta{},shift{},u{}; I target=0,upper=0,minTop=0; int q=0;
 uint64_t nodes=0;
 bool rec(int i,I P,I N,I z){
  nodes++;
  if(P<0||N<0)return false;
  if(i==n)return z==0;
  // The positive cost is at the upper corner; the negative cost at the lower.
  if(delta[i]>P+N)return false;
  I W=w[i],M=i+1<n?w[i+1]:0,S=i+1<n?shift[i+1]:0;
  I lo=max(-N,ce(z+S-P*M,W)),hi=min(P-delta[i],fl(z+N*M,W));
  if(i==0)lo=max(lo,minTop);
  if(lo>hi)return false;
  // Try the closest coefficient first. This affects speed only.
  I center=min(hi,max(lo,fl(z,W)));
  for(I d=0;d<=max(center-lo,hi-center);d++)for(int sg=0;sg<(d?2:1);sg++){
   I x=center+(sg?-d:d);if(x<lo||x>hi)continue;
   I P2=P-pos(x+delta[i]),N2=N-pos(-x),z2=z-W*x;
   if(P2<0||N2<0||z2< -N2*M||z2+S>P2*M)continue;
   u[i]=x;if(rec(i+1,P2,N2,z2))return true;
  }
  return false;
 }
 bool box(const A& aa,const A& bb,bool downward){
  a=aa;b=bb;target=upper=0;I width=0;
  for(int i=0;i<n;i++){assert(a[i]<=b[i]);target+=w[i]*a[i];upper+=w[i]*b[i];width+=b[i]-a[i];}
  assert(target>0&&upper>=target);
  int limit=min<I>(h,h*w[0]/upper);
  for(q=1;q<=limit;q++){
   if(q*width>2*h-q)continue;
   I S=0;for(int i=n-1;i>=0;i--){delta[i]=q*(b[i]-a[i]);S+=w[i]*delta[i];shift[i]=S;}
   minTop=downward?q*(a[0]-1):-h;
   if(rec(0,h,h-q,q*target)){
    I p=0,nn=0,z=0;for(int i=0;i<n;i++){p+=pos(u[i]+delta[i]);nn+=pos(-u[i]);z+=w[i]*u[i];}
    assert(p<=h&&nn<=h-q&&z==q*target&&u[0]>=minTop);return true;
   }
  }
  return false;
 }
};
struct Cover{
 Solver s; I cutoff; ofstream* out; uint64_t branches=0,witnesses=0,empty=0; bool downward;
 bool impossible(const A& a){I sum=0;for(int i=s.n-1;i>=1;i--){sum+=s.w[i]*a[i];if(sum>=s.w[i-1])return true;}return sum>cutoff;}
 bool go(A& a,A& b){
  branches++;
  if(impossible(a)){empty++;*out<<"E\n";return true;}
  if(s.box(a,b,downward)){witnesses++;*out<<"W "<<s.q;for(int i=0;i<s.n;i++)*out<<" "<<s.u[i];*out<<"\n";return true;}
  int split=-1;I width=0;for(int i=1;i<s.n;i++)if(b[i]-a[i]>width){width=b[i]-a[i];split=i;}
  if(split<0){cerr<<"BAD LOWER point";for(int i=0;i<s.n;i++)cerr<<" "<<a[i];cerr<<"\n";return false;}
  I oldB=b[split],oldA=a[split],mid=(oldA+oldB)/2;
  *out<<"S "<<split<<" "<<mid<<"\n";
  b[split]=mid;if(!go(a,b))return false;b[split]=oldB;a[split]=mid+1;if(!go(a,b))return false;a[split]=oldA;return true;
 }
 bool run(int h,const vector<I>& w,I top,I R,bool down,ofstream& o){s.h=h;s.n=w.size();for(int i=0;i<s.n;i++)s.w[i]=w[i];cutoff=R;out=&o;downward=down;A a{},b{};a[0]=b[0]=top;for(int i=1;i<s.n;i++)b[i]=(w[i-1]-1)/w[i];
  o<<"L "<<top<<" "<<R<<" "<<down<<"\n";bool res=go(a,b);cout<<" layer "<<top<<" cutoff "<<R<<" nodes "<<branches<<" witness "<<witnesses<<" empty "<<empty<<" repnodes "<<s.nodes<<"\n";return res;
 }
};
bool certify(int h,const vector<I>& w,I T,ofstream& out){
 assert(!w.empty()&&w.back()==1&&T>w[0]);for(size_t i=1;i<w.size();i++)assert(w[i-1]>w[i]);
 Solver s;s.h=h;s.n=w.size();for(int i=0;i<s.n;i++)s.w[i]=w[i];A d{};I x=T;for(int i=0;i<s.n;i++){d[i]=x/w[i];x%=w[i];}assert(x==0);
 if(s.box(d,d,false)){cerr<<"BAD UPPER "<<T<<"\n";return false;}
 cout<<"h "<<h<<" k "<<w.size()+1<<" value "<<T<<" admissibility nodes "<<s.nodes<<"\n";
 out<<"K "<<w.size()+1<<" "<<T<<"\n";
 I t=T/w[0],R=T%w[0];
 if(t>1){Cover c;if(!c.run(h,w,t-1,w[0]-1,true,out))return false;}
 if(R>0){Cover c;if(!c.run(h,w,t,R-1,false,out))return false;}
 return true;
}
int main(int argc,char**argv){int h=argc>1?atoi(argv[1]):311;vector<I> a;
 if(h==311)a={1,312,97033,15185664,3148494648,520768198705,62232351390997};
 else if(h==312)a={1,313,97657,15283477,3184057709,529508359361,61641902683550};
 else if(h==245)a={1,246,60271,7443468,1215766686,158536544509,14981306408989};
 else if(h==246)a={1,247,60763,7504354,1233215508,161919506030,14962890868513};
 else return 2;
 ofstream out("certificate-"+to_string(h)+".txt");out<<"H "<<h<<"\n";vector<I>w{1};for(size_t k=1;k<a.size();k++){if(!certify(h,w,a[k],out))return 1;w.insert(w.begin(),a[k]);}out<<"END\n";cout<<"PASS "<<h<<"\n";
}
