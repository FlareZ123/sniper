// Agent 28 six-balanced signed-three index>=7 census, adapted from DirectionGap7.cpp.
// Exact finite certificate for 221-hole direction excess seven. Build with g++ -O3 -std=c++17; keep assertions.
// Optional first and past-last projective case indices split the search.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;using V=vector<int>;using Pt=pair<int,int>;using Neg=array<int,3>;
constexpr U ALL=(1u<<17)-1;int m(int x){x%=17;return x<0?x+17:x;}int pw(int x,int n){int a=1;while(n-->0)a=m(a*x);return a;}int inv(int x){assert(m(x));return pw(m(x),15);}U rot(U u,int a){a=m(a);return ((u<<a)|(u>>(17-a)))&ALL;}
struct Mat{int a,b,c,d;array<int,18> perm;int pt(int k)const{int x=k/17,y=k%17;return 17*m(c*y+d*x)+m(a*y+b*x);}};
struct Case{V dirs;vector<Mat> stab;};
vector<Case> cases(){vector<Mat> group;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(m(a*d-b*c)&&(a?a:b?b:c?c:d)==1){Mat g{a,b,c,d,{}};for(int x=0;x<18;x++){int u=x==17?a:m(a*x+b),w=x==17?c:m(c*x+d);g.perm[x]=w?m(u*inv(w)):17;}group.push_back(g);}assert(group.size()==4896);set<U> rem;for(U u=0;u<(1u<<18);u++)if(__builtin_popcount(u)==6)rem.insert(u);vector<Case> out;while(!rem.empty()){U z=*rem.begin(),rep=1u<<18;V dirs;for(int x=0;x<18;x++)if(z&(1u<<x))dirs.push_back(x);for(auto &g:group){U w=0;for(int x:dirs)w|=1u<<g.perm[x];rem.erase(w);if((w&3)==3&&(w&(1u<<17)))rep=min(rep,w);}assert(rep<(1u<<18));dirs.clear();for(int x=0;x<18;x++)if(rep&(1u<<x))dirs.push_back(x);vector<Mat> stab;for(auto &g:group){U w=0;for(int x:dirs)w|=1u<<g.perm[x];if(w==rep)stab.push_back(g);}out.push_back({dirs,stab});}assert(out.size()==10);return out;}
int diff(int p,int q){return 17*m(p/17-q/17)+m(p%17-q%17);}int scale(int p,int a){return 17*m(a*(p/17))+m(a*(p%17));}
Neg canon(Neg n,const vector<Mat>& stab){if(n[0]==n[1]&&n[1]==n[2])return {0,0,0};Neg best={289,289,289};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(n[i]!=n[j]){int k=3-i-j;assert(k>=0&&k<3);int v=diff(n[j],n[i]),w=diff(n[k],n[i]);for(auto &g:stab){int x=g.pt(v),y=g.pt(w),a=inv(x/17?x/17:x%17);Neg z={0,scale(x,a),scale(y,a)};sort(z.begin(),z.end());best=min(best,z);}}return best;}
set<Neg> negative_cases(const Case& c){set<Neg> out;out.insert({0,0,0});for(int s=0;s<18;s++){int v=s==17?1:17+s;for(int w=0;w<289;w++)out.insert(canon({0,v,w},c.stab));}return out;}
struct Cap{array<U,4> a={ALL,0,0,0};void add(int t){U b=1u<<t;int k=1;while(a[k]&b)k++;assert(k<4);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=3;while(!(a[k]&b))k--;a[k]^=b;}};
int comb(int n,int k){if(n<k)return 0;int a=1;for(int i=0;i<k;i++)a=a*(n-i)/(i+1);return a;}
struct Search{V d;Neg neg;bool ordinary;array<int,17> need;array<U,17> allowed;vector<Pt> pts;uint64_t nodes=0,sols=0;map<pair<int,int>,uint64_t> hist;vector<vector<Pt>> examples;map<U,set<int>> amplitudes;
Search(V ds,Neg n,bool o=false):d(ds),neg(n),ordinary(o){assert(d.back()==17);d.pop_back();need.fill(1);allowed.fill(ALL);if(o)allowed[0]=1;else for(int k:neg){need[k/17]++;allowed[k/17]&=~(1u<<(k%17));}}
void leaf(array<Cap,5>&cap){for(auto c:cap)for(U a:c.a)assert(!a);++sols;assert(pts.size()==(ordinary?17u:20u));int n=0,idx=16;U mask=0;for(int a=0;a<18;a++){int cnt[17]={};if(!ordinary)for(int k:neg)cnt[a==17?k/17:m(k%17-a*(k/17))]++;for(auto [x,y]:pts)cnt[a==17?x:m(y-a*x)]--;bool ok=true;for(int t:cnt)ok&=t==-1;if(ok){n++;mask|=1u<<a;}}
 if(ordinary&&n==17)return;
 for(int e=1;e<16&&idx==16;e++)for(int j=0;j<=e;j++){int s=0;if(!ordinary)for(int k:neg)s-=pw(k/17,j)*pw(k%17,e-j);for(auto [x,y]:pts)s+=pw(x,j)*pw(y,e-j);if(m(s))idx=e;}++hist[{n,idx}];if(idx>=7){assert(n==8&&idx==8);examples.push_back(pts);}
}
void choose(U rows,int x,int k,U mb,array<Cap,5> cap){if(!k){rec(rows,cap);return;}for(U u=mb;u;u&=u-1){if(__builtin_popcount(u)<k)break;int y=__builtin_ctz(u);auto c=cap;for(int j=0;j<5;j++)c[j].take(m(y-d[j]*x));pts.emplace_back(x,y);choose(rows,x,k-1,u&(u-1),c);pts.pop_back();}}
void rec(U rows,array<Cap,5> cap){++nodes;if(!rows){leaf(cap);return;}int best=10000,xbest=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=allowed[x];for(int j=0;j<5;j++)c&=rot(cap[j].a[0],d[j]*x);int k=comb(__builtin_popcount(c),need[x]);if(k<best){best=k;xbest=x;mb=c;if(k<=1)break;}}if(!best)return;choose(rows^(1u<<xbest),xbest,need[xbest],mb,cap);}
void run(){array<Cap,5> cap;if(!ordinary)for(int j=0;j<5;j++)for(int k:neg)cap[j].add(m(k%17-d[j]*(k/17)));rec(ALL,cap);}};
int main(int argc,char**argv){auto cs=cases();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):cs.size();uint64_t nodes=0,sols=0,high=0,cnt=0;
 for(int i=lo;i<hi;i++){auto&c=cs[i];auto ns=negative_cases(c);cout<<"case "<<i<<" dirs";for(int x:c.dirs)cout<<" "<<x;cout<<" stab="<<c.stab.size()<<" negcases="<<ns.size()<<endl;uint64_t n0=0,s0=0,h0=0;map<pair<int,int>,uint64_t>hist;
  for(Neg neg:ns){Search s(c.dirs,neg);s.run();nodes+=s.nodes;n0+=s.nodes;sols+=s.sols;s0+=s.sols;cnt++;
   for(auto [k,v]:s.hist){hist[k]+=v;if(k.second>=7){assert(k==make_pair(8,8));high+=v;h0+=v;}}
   for(auto &p:s.examples){cout<<" negatives";for(int k:neg)cout<<" "<<k/17<<","<<k%17;cout<<" positives";for(auto [x,y]:p)cout<<" "<<x<<","<<y;cout<<endl;}
  }
  cout<<"TOTAL "<<i<<" nodes "<<n0<<" sols "<<s0<<" high "<<h0;for(auto [k,v]:hist)cout<<" ("<<k.first<<","<<k.second<<")="<<v;cout<<endl;
 }
 if(lo==0&&hi==10)assert(high==4&&sols==13);
 cout<<"TOTAL cases="<<cnt<<" nodes="<<nodes<<" sols="<<sols<<" index>=7 "<<high<<endl;
}
