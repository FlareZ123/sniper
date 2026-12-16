// Independent exact rank-two low-excess enumeration, Agent 141.
// g++ -std=c++17 -O3 -Wall -Wextra rank_two_excess3.cpp -o rank3
// ./rank3 small 8 2 ; ./rank3 core 18 3
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using U=uint32_t;using L=uint64_t;using G=std::array<U,24>;
int pc(U x){return __builtin_popcount(x);}int ct(U x){return __builtin_ctz(x);}
U bit(int i){return U(1)<<i;} U mask(int n){return bit(n)-1;}
int edges(const G&g,int n){int ans=0;for(int i=0;i<n;++i)ans+=pc(g[i]);return ans/2;}
void add(G&g,int i,int j){g[i]|=bit(j);g[j]|=bit(i);}
void rem(G&g,int i,int j){g[i]&=~bit(j);g[j]&=~bit(i);}
int ntri(const G&g,int n){int a=0;for(int i=0;i<n;++i){U q=g[i];while(q){int j=ct(q);q&=q-1;if(i<j)a+=pc(g[i]&g[j]);}}assert(a%3==0);return a/3;}
std::vector<std::vector<int>> twins(const G&g,int n){std::vector<std::vector<int>> a;for(int i=0;i<n;++i){bool found=false;for(auto&c:a){int j=c[0];if(((g[i]^g[j])&~(bit(i)|bit(j)))==0){c.push_back(i);found=true;break;}}if(!found)a.push_back({i});}return a;}
// Connected graphs have <=9 vertices in the internal graphs used here.
// Canonicalize by exhaustive permutations within degree classes, skipping
// choices differing by an actual twin transposition. Cache compressed raw keys.
std::map<std::pair<int,L>,L> cancache;
L canon_component(const G&g,int n){assert(n<=11);L raw=0;int b=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++b)if(g[i]&bit(j))raw|=L(1)<<b;auto k=std::make_pair(n,raw);auto ci=cancache.find(k);if(ci!=cancache.end())return ci->second;
  std::array<int,24> deg{},tc{},order{},need{};auto ts=twins(g,n);for(int c=0;c<(int)ts.size();++c)for(int i:ts[c])tc[i]=c;
  for(int i=0;i<n;++i) need[i]=deg[i]=pc(g[i]);
  std::sort(need.begin(),need.begin()+n); L best=~L(0);
  auto go=[&](auto&&self,int pos,U used)->void{if(pos==n){L x=0;int h=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++h)if(g[order[i]]&bit(order[j]))x|=L(1)<<h;best=std::min(best,x);return;}
    U done=0;for(int i=0;i<n;++i)if(!(used&bit(i))&&deg[i]==need[pos]&&!(done&bit(tc[i]))){done|=bit(tc[i]);order[pos]=i;self(self,pos+1,used|bit(i));}};
  go(go,0,0);cancache.emplace(k,best);return best;
}
std::vector<std::pair<int,L>> key(const G&g,int n){std::vector<std::pair<int,L>> out;U rest=mask(n);while(rest){U c=bit(ct(rest)),todo=c;while(todo){int v=ct(todo);todo&=todo-1;U add=g[v]&~c;c|=add;todo|=add;}rest&=~c;std::vector<int> v;while(c){v.push_back(ct(c));c&=c-1;}G h{};int s=v.size();for(int i=0;i<s;++i)for(int j=i+1;j<s;++j)if(g[v[i]]&bit(v[j]))add(h,i,j);out.emplace_back(s,canon_component(h,s));}std::sort(out.begin(),out.end());return out;}
std::vector<std::vector<G>> internal(int n,int bound){std::vector<std::vector<G>> out(bound+1);out[0].push_back({});for(int k=1;k<=bound;++k){std::map<std::vector<std::pair<int,L>>,G> uniq;for(G g:out[k-1]){auto ts=twins(g,n);for(int i=0;i<(int)ts.size();++i)for(int j=i;j<(int)ts.size();++j){if(i==j&&ts[i].size()<2)continue;int u=ts[i][0],v=ts[j][i==j];if(g[u]&bit(v))continue;add(g,u,v);uniq.emplace(key(g,n),g);rem(g,u,v);}}for(auto&kv:uniq)out[k].push_back(kv.second);}return out;}
std::pair<int,int> score(const G&g,int n,int cutoff=1000000){std::array<int,24>d{};for(int i=0;i<n;++i)d[i]=pc(g[i]);int P=0,R=0;for(int i=0;i<n;++i){int l=0,h=0,q=0;U m=g[i];while(m){int j=ct(m);m&=m-1;l+=d[j]<d[i];h+=d[j]>d[i];q+=d[j]==d[i];}P+=l*h+q*(l+h)+q*(q-1)/2;R+=q;if(P>cutoff)return {P,-1};}assert(R%2==0);return {P,R/2};}
std::string enc(const G&g,int n){std::string s;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)s+=(g[i]&bit(j))?'1':'0';return s;}
bool star(const G&A,int a,int k){if(edges(A,a)!=k)return false;for(int i=0;i<a;++i)if(pc(A[i])==k)return true;return false;}
struct Result{int best=1000000,best0=1000000,minR=1000000;L visited=0,passed=0,nties=0,nties0=0,nonstar=0;std::string example,example0;std::set<L> iso,iso0;
 void record(const G&g,int n,int P,int R,bool canonical){++passed;if(P<best){best=P;nties=nonstar=0;example=enc(g,n);iso.clear();}if(P==best){++nties;nonstar+=!canonical;if(n<=10)iso.insert(canon_component(g,n));}if(R==0){if(P<best0){best0=P;nties0=0;example0=enc(g,n);iso0.clear();}if(P==best0){++nties0;if(n<=10)iso0.insert(canon_component(g,n));}}minR=std::min(minR,R);}
 void print(int n,int k,int e,int UPP,int T){std::cout<<"n="<<n<<" k="<<k<<" e="<<e<<" U="<<UPP<<" tmax="<<T<<" visited="<<visited<<" passed="<<passed<<" minP="<<best<<" ties="<<nties<<" minR="<<minR<<" minP_R0="<<best0<<" tiesR0="<<nties0<<" nonstar="<<nonstar<<" iso="<<iso.size()<<" isoR0="<<iso0.size()<<"\nexample "<<example<<"\nexampleR0 "<<example0<<std::endl;for(L z:iso)std::cout<<"iso-code "<<z<<"\n";for(L z:iso0)std::cout<<"isoR0-code "<<z<<"\n";}
};
// Full labeled enumeration of small orders, in the complement if sparser.
void small(int n,int k){int M=n/2,e=M*(n-M)-(n%2==0)+k,N=n*(n-1)/2;assert(e<=N&&N<64);bool complement=e>N-e;int m=complement?N-e:e;std::vector<std::pair<int,int>> es;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)es.emplace_back(i,j);Result res;L x=(L(1)<<m)-1,lim=L(1)<<N;for(;;){G g{};if(complement)for(int i=0;i<n;++i)g[i]=mask(n)^bit(i);L q=x;while(q){int p=__builtin_ctzll(q);q&=q-1;auto [i,j]=es[p];if(complement)rem(g,i,j);else add(g,i,j);}++res.visited;auto [P,R]=score(g,n);res.record(g,n,P,R,false);if(m==0)break;L a=x&-x,b=x+a;x=b|(((b^x)/a)>>2);if(x>=lim)break;}res.print(n,k,e,-1,-1);}
struct Core{
 int n,a,b,k,e,Upp,ta,tb,m;G A{},B{},g{};Result& res;
 std::array<int,24> di{},d{},adeg{},agroup{},bgroup{},last{},prevdeg{},delcol{},delrow{};int ngA=0,ngB=0;
 std::vector<std::vector<int>> Agroup,Bgroup;
 bool goodshape=false;L nodes=0;
 Core(int n_,int a_,int k_,int e_,int U_,int ta_,int tb_,int m_,Result& rr):n(n_),a(a_),b(n_-a_),k(k_),e(e_),Upp(U_),ta(ta_),tb(tb_),m(m_),res(rr){}
 // A twin class's deletion counts may be ordered nonincreasingly by a
 // permutation in that class. B permutations preserve the assigned row sets.
 // Only the first d vertices in each current B twin subdivision are selected.
 void evaluate(int triangles){++res.visited;if(triangles>Upp)return;int sumsq=0;for(int i=0;i<n;++i)sumsq+=d[i]*d[i];if(n*(ta+tb)>n*e-sumsq+6*Upp)return;auto [P,R]=score(g,n,Upp);if(P<=Upp)res.record(g,n,P,R,goodshape);}
 void rows(int row,int left,int triangles){++nodes;if(triangles>Upp+left*(ta+tb))return;if(row==a){if(left==0)evaluate(triangles);return;}if(left==0){evaluate(triangles);return;}
  int remainCap=0,maxloss=0;for(int i=row;i<a;++i){remainCap+=std::min(b-di[i],prevdeg[agroup[i]]);maxloss=std::max(maxloss,di[i]);}if(remainCap<left)return;int maxB=0,bCap=0;for(int j=0;j<b;++j){int v=a+j;int cap=d[v]-2*di[v];if(cap>0){maxB=std::max(maxB,di[v]);bCap+=std::min(cap,a-row);}}if(bCap<left||triangles-left*(maxloss+maxB)>Upp)return;
  // Untouched vertices in a balanced cut produce all-tie nontriangle paths.
  if(a==b){int x=0,y=0;for(int i=0;i<a;++i)if(di[i]==0&&delrow[i]==0)x++;for(int j=0;j<b;++j)if(di[a+j]==0&&delcol[j]==0)y++;x=std::max(0,x-left);y=std::max(0,y-left);if(x&&y&&triangles-left*(maxloss+maxB)+x*y*(x+y-2)/2>Upp)return;}
  std::map<std::pair<int,int>,std::vector<int>> groups;for(int j=0;j<b;++j){int v=a+j;if(d[v]>2*di[v])groups[{bgroup[j],delcol[j]}].push_back(j);}
  std::vector<std::vector<int>> choices;for(auto& p:groups)choices.push_back(p.second);int upper=std::min({left,b-di[row],prevdeg[agroup[row]]});int old=prevdeg[agroup[row]];
  auto select=[&](auto&&self,int z,int used,int tri)->void{if(z==(int)choices.size()){prevdeg[agroup[row]]=used;delrow[row]=used;rows(row+1,left-used,tri);delrow[row]=0;prevdeg[agroup[row]]=old;return;}
    const auto&c=choices[z];int cap=std::min((int)c.size(),upper-used);self(self,z+1,used,tri);for(int q=0;q<cap;++q){int j=c[q],v=a+j;int lost=pc(g[row]&g[v]);rem(g,row,v);--d[row];--d[v];delcol[j]|=int(bit(row));tri-=lost;self(self,z+1,used+q+1,tri);}for(int q=0;q<cap;++q){int j=c[q],v=a+j;add(g,row,v);++d[row];++d[v];delcol[j]&=~int(bit(row));}
  };select(select,0,0,triangles);
 }
 void pair(const G&aa,const G&bb){A=aa;B=bb;Agroup=twins(A,a);Bgroup=twins(B,b);di={};d={};g={};delcol={};delrow={};prevdeg.fill(24);for(int h=0;h<(int)Agroup.size();++h)for(int i:Agroup[h])agroup[i]=h;for(int h=0;h<(int)Bgroup.size();++h)for(int j:Bgroup[h])bgroup[j]=h;
  int maxA=0,maxB=0;for(int i=0;i<a;++i){di[i]=pc(A[i]);d[i]=b+di[i];maxA=std::max(maxA,di[i]);g[i]=A[i]|(mask(b)<<a);}for(int j=0;j<b;++j){di[a+j]=pc(B[j]);d[a+j]=a+di[a+j];maxB=std::max(maxB,di[a+j]);g[a+j]=(B[j]<<a)|mask(a);}if(maxA>b||maxB>a)return;
  int tri=ta*b+tb*a+ntri(A,a)+ntri(B,b);if(tri-m*(maxA+maxB)>Upp)return;
  goodshape=(m==0&&ta==k&&tb==0&&a==n/2-(n%2==0)&&star(A,a,k));rows(0,m,tri);
 }
};
void core(int n,int k){int M=n/2,e=M*(n-M)-(n%2==0)+k,Upp=k*(M+1);int T=(n*n*e-4*e*e+6*n*Upp)/(n*n);assert(n<=22&&T<=8);Result res;for(int a=1;a<=M;++a){int b=n-a;if(e-a*b>T)continue;auto A=internal(a,T),B=internal(b,T);std::cout<<"cut "<<a<<","<<b<<" internal types";for(int t=0;t<=T;++t)std::cout<<" "<<A[t].size()<<"/"<<B[t].size();std::cout<<std::endl;
 for(int t=std::max(0,e-a*b);t<=T;++t){int m=t-(e-a*b);if(m<0||m>a*b)continue;for(int ta=0;ta<=t;++ta){int tb=t-ta;Core cc(n,a,k,e,Upp,ta,tb,m,res);L before=res.visited,pass=res.passed;for(auto&aa:A[ta])for(auto&bb:B[tb])cc.pair(aa,bb);if(res.passed>pass)std::cout<<"found a="<<a<<" t="<<t<<" m="<<m<<" ta="<<ta<<" evaluated="<<res.visited-before<<" accepted="<<res.passed-pass<<std::endl;}}
 }
 res.print(n,k,e,Upp,T);assert(res.best<=Upp&&res.best0<=Upp);}
int main(int argc,char**argv){assert(argc==4);std::string mode=argv[1];int n=atoi(argv[2]),k=atoi(argv[3]);if(mode=="small")small(n,k);else if(mode=="core")core(n,k);else abort();}
