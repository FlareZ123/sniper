#include <bits/stdc++.h>
using namespace std;
using P=pair<int,int>;
const int N=15;int n;vector<P>E;long long labelled=0,canon=0;map<string,long long>counts;
int D[N][N];
bool cross(P p,P q){auto [a,b]=p;auto[c,d]=q;return a!=c&&a!=d&&b!=c&&b!=d&&((a<c&&c<b)!=(a<d&&d<b));}
vector<P> H,F,L;vector<vector<int>> U;vector<vector<P>> comps;
string classify(){
 H.clear();F.clear();L.clear();U.clear();comps.clear();
 int mask[N]={},B[N]={};for(int k=0;k<n;k++){mask[E[k].first]^=1<<k;mask[E[k].second]^=1<<k;}
 for(int i=1;i<n;i++)B[i]=B[i-1]^mask[i-1];
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){D[a][b]=D[b][a]=__builtin_popcount((unsigned)(B[a]^B[b]))/2;if(!D[a][b])return "zero";if(D[a][b]==1)H.emplace_back(a,b);}
 for(int i=0;i<(int)H.size();i++)for(int j=0;j<i;j++)if(cross(H[i],H[j]))return "H-cross";
 for(auto[a,b]:H)for(int x=a+1;x<b;x++)for(int y=0;y<n;y++)if(y<a||y>b)if(D[x][y]!=min(D[x][a]+D[a][y],D[x][b]+D[b][y]))return "H-sep";
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(D[a][b]>=2){bool irr=true;for(int x=0;x<n;x++)if(x!=a&&x!=b&&D[a][x]+D[x][b]==D[a][b]){irr=false;break;}if(irr)(D[a][b]==2?F:L).emplace_back(a,b);}
 for(P h:H)for(P f:F)if(cross(h,f))return "H-F-cross";
 int fsize=F.size();vector<int>seen(fsize,0);
 for(int i=0;i<fsize;i++)if(!seen[i]){
  vector<int> q{i};seen[i]=1;int us=0;vector<P> C;
  for(int j=0;j<(int)q.size();j++){P p=F[q[j]];us|=(1<<p.first)|(1<<p.second);C.push_back(p);for(int k=0;k<fsize;k++)if(!seen[k]&&cross(p,F[k])){seen[k]=1;q.push_back(k);}}
  vector<int> u;for(int a=0;a<n;a++)if(us>>a&1)u.push_back(a);for(int a:u)for(int b:u)if(D[a][b]>2)return "F-component";U.push_back(u);comps.push_back(C);
 }
 if(L.empty())return "short-yes";
 vector<P> irr=H;irr.insert(irr.end(),F.begin(),F.end());irr.insert(irr.end(),L.begin(),L.end());
 for(int i=0;i<(int)irr.size();i++)for(int j=0;j<i;j++)if(cross(irr[i],irr[j])){
  auto[a,c]=irr[i];auto[b,d]=irr[j];int A=D[a][c],B=D[b][d];bool ok=false;
  for(int x=1;x<A;x++)for(int y=1;y<B;y++)if(D[a][b]<=x+y&&x+y<=A+B-D[c][d]&&D[a][d]-B<=x-y&&x-y<=A-D[b][c])ok=true;
  if(!ok)return "integer-cross";
 }
 return "long-open";
}
void printp(ostream& o,P p){o<<"["<<p.first<<","<<p.second<<"]";}
template<class T,class Fn>void arr(ostream& o,const vector<T>&v,Fn fn){o<<"[";bool first=true;for(const T&x:v){if(!first)o<<",";first=false;fn(o,x);}o<<"]";}
ofstream out;
void writecase(){out<<"{\"E\":";arr(out,E,printp);out<<",\"D\":[";for(int a=0;a<n;a++){if(a)out<<",";out<<"[";for(int b=0;b<n;b++){if(b)out<<",";out<<D[a][b];}out<<"]";}out<<"],\"H\":";arr(out,H,printp);out<<",\"comps\":[";for(int i=0;i<(int)U.size();i++){if(i)out<<",";out<<"[";arr(out,U[i],[](ostream&o,int a){o<<a;});out<<",";arr(out,comps[i],printp);out<<"]";}out<<"],\"long\":";arr(out,L,printp);out<<"}\n";}
bool canonical(){
 int lo=n,local=n;for(auto[a,b]:E){int d=min(b-a,n-b+a);lo=min(lo,d);if(a==0)local=min(local,b);}if(local!=lo)return false;
 array<P,N> s,t;copy(E.begin(),E.end(),s.begin());sort(s.begin(),s.begin()+n);
 // Only transformations carrying some shortest-distance edge to (0,lo) can improve s.
 for(auto[a,b]:E){int d=(b-a+n)%n;if(min(d,n-d)!=lo)continue;
  for(int sign:{1,-1})for(int zero:{a,b}){
    int v=(sign*(a+b-2*zero)+n)%n;if(v!=lo)continue;
    if(sign==1&&zero==0)continue;
    int j=0;for(auto[x,y]:E){x=(sign*(x-zero)+n)%n;y=(sign*(y-zero)+n)%n;if(x>y)swap(x,y);t[j++]={x,y};}sort(t.begin(),t.begin()+n);if(lexicographical_compare(t.begin(),t.begin()+n,s.begin(),s.begin()+n))return false;
  }
 }
 return true;
}
#include "slot-solver.hpp"
long long maxNodes=0,greedyFail=0,closureNo=0,closureYes=0,closureOpen=0,exactNo=0,exactYes=0;ofstream badout;
void done(){labelled++;if(!canonical())return;canon++;string k=classify();counts[k]++;if(k=="long-open"){
 Solver solver;vector<int>s(solver.k);iota(s.begin(),s.end(),0);vector<P>next;int z=solver.closure(s,next);if(z<0){closureNo++;exactNo++;return;}if(z>0){closureYes++;exactYes++;return;}closureOpen++;
 bool greedy=solver.rec(s,true);if(greedy){exactYes++;return;}solver.nodes=0;bool yes=solver.rec(s,false);maxNodes=max(maxNodes,solver.nodes);if(yes){greedyFail++;exactYes++;writecase();}else{exactNo++;writecase();}
}}
void gen(int mask);
void cyc(int a,vector<int>&p,int rem,int unchosen){
 if(p.size()==2|| (p.size()>=3&&p[1]<p.back())){
  int x=p.back();E.emplace_back(min(x,a),max(x,a));gen(unchosen);E.pop_back();
 }
 for(int bits=rem;bits;bits&=bits-1){int x=__builtin_ctz((unsigned)bits);int y=p.back();E.emplace_back(min(x,y),max(x,y));p.push_back(x);cyc(a,p,rem^(1<<x),unchosen^(1<<x));p.pop_back();E.pop_back();}
}
void gen(int mask){if(!mask){done();return;}if((mask&(mask-1))==0)return;int a=__builtin_ctz((unsigned)mask);int rem=mask^(1<<a);vector<int>p{a};cyc(a,p,rem,rem);}
int main(int argc,char**argv){if(argc!=2)return 2;n=atoi(argv[1]);if(n<3||n>N)return 2;out.open(string("/tmp/a78/solve")+to_string(n)+".jsonl");if(!out)return 2;auto t=chrono::steady_clock::now();gen((1<<n)-1);cerr<<n<<" labelled="<<labelled<<" dihedral="<<canon<<" ";for(auto[k,v]:counts)cerr<<k<<"="<<v<<" ";cerr<<" closureNo="<<closureNo<<" closureYes="<<closureYes<<" closureOpen="<<closureOpen<<" exactNo="<<exactNo<<" exactYes="<<exactYes<<" greedyFail="<<greedyFail<<" maxNodes="<<maxNodes<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";}
