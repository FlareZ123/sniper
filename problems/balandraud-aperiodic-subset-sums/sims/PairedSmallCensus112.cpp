#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <map>
#include <numeric>
#include <vector>
using U=uint64_t;using I=int64_t;
I F(I n){return 1+(n+1)*(n+1)/4;}
void part(int n,int cap,std::vector<int>&v,std::vector<std::vector<int>>&out){if(!n){out.push_back(v);return;}for(int k=1;k<=std::min(n,cap);++k){v.push_back(k);part(n-k,k,v,out);v.pop_back();}}
std::vector<std::vector<int>> groups(int n){std::vector<std::vector<int>> out={{}};for(int p=2;p<=n;++p){if(n%p)continue;int e=0;while(n%p==0){++e;n/=p;}std::vector<std::vector<int>> parts;std::vector<int> v;part(e,e,v,parts);std::vector<std::vector<int>> nxt;for(auto a:out)for(auto b:parts){auto c=a;for(int k:b){int r=1;for(int i=0;i<k;++i)r*=p;c.push_back(r);}nxt.push_back(c);}out=nxt;}return out;}
struct Gr {int q,chunks;U full;std::vector<int> mod,dirs;std::vector<std::vector<int>> add;std::vector<std::array<std::array<U,256>,6>> tab;Gr(std::vector<int> m):mod(m){q=std::accumulate(m.begin(),m.end(),1,std::multiplies<int>());chunks=(q+7)/8;full=(U(1)<<q)-1;add.assign(q,std::vector<int>(q));tab.resize(q);for(int a=0;a<q;++a)for(int b=0;b<q;++b){int x=a,y=b,c=0,s=1;for(int p:mod){c+=s*((x%p+y%p)%p);x/=p;y/=p;s*=p;}add[a][b]=c;}for(int a=1;a<q;++a){int b=0;while(add[a][b])++b;if(a<b)dirs.push_back(a);}for(int a=0;a<q;++a)for(int j=0;j<chunks;++j)for(int b=0;b<256;++b){U v=0;for(int k=0;k<8;++k)if((b>>k&1)&&8*j+k<q)v|=U(1)<<add[a][8*j+k];tab[a][j][b]=v;}}
U shift(U x,int a)const{if(!a)return x; if(mod.size()==1)return ((x<<a)|(x>>(q-a)))&full;const auto&t=tab[a];U v=0;for(int j=0;j<chunks;++j){v|=t[j][x&255];x>>=8;}return v;}
};
struct Profile {int M,m,D,r,j,s,b,v;};
struct Search{const Gr&g;Profile p;int threshold;std::vector<int> ws,as;I nodes=0,leaves=0,fail=0;Search(const Gr&g,Profile p):g(g),p(p){threshold=std::min<I>(g.q,F(p.m)-g.q);for(int i=0;i<p.r;++i)ws.push_back(4);for(int i=0;i<p.j;++i)ws.push_back(3);for(int i=0;i<p.s;++i)ws.push_back(2);for(int i=0;i<p.b;++i)ws.push_back(1);}
void go(int i,int st,U used,U A,U Y){++nodes;if(__builtin_popcountll(Y)>=threshold)return;if(i==(int)ws.size()){++leaves;if(A!=g.full)return;++fail;if(fail<=10){printf("FAIL M%d m%d [%d,%d,%d,%d] mod",p.M,p.m,p.r,p.j,p.s,p.b);for(int x:g.mod)printf(" %d",x);printf(" dirs");for(int x:as)printf(" %d",x);printf(" Y=%d A=%d\n",__builtin_popcountll(Y),__builtin_popcountll(A));}return;}int w=ws[i],left=1;while(i+left<(int)ws.size()&&ws[i+left]==w)++left;for(int j=st;j+left<=(int)g.dirs.size();++j){if(used>>j&1)continue;int a=g.dirs[j],ka=0;U A2=A,Y2=Y;for(int k=1;k<=w;++k){ka=g.add[ka][a];U A1=g.shift(A,ka);A2|=A1;Y2|=g.shift(Y,ka);if(w>=3&&k<w)Y2|=A1;}as.push_back(a);go(i+1,i+1<(int)ws.size()&&ws[i+1]==w?j+1:0,used|(U(1)<<j),A2,Y2);as.pop_back();}}
};
int main(){I profiles=0,types=0,nodes=0,leaves=0,fail=0;for(int M=4;M<100;M+=4){auto gs=groups(M/2);for(auto mod:gs){Gr g(mod);for(int m=2;m<21;++m){if(F(m)<=M/2+1||F(m-1)>=M)continue;int D=std::max<I>(1,M-F(m)+1),v2=2*m-3-4*D;if(v2<0)continue;for(int r=0;4*r<=m;++r)for(int j=0;4*r+3*j<=m;++j)for(int s=0;4*r+3*j+2*s<=m;++s){int b=m-4*r-3*j-2*s,v=j+2*s+b;if(v*v>v2||r+j+s+b>(int)g.dirs.size())continue;int d=(m-v)/2;if(d<2)continue;I z=F(d-1)+F(m-d-1)-1;if(z>=M/2||M/2+z>=F(m)||M/2-z<D)continue;Profile p={M,m,D,r,j,s,b,v};++profiles;Search se(g,p);se.go(0,0,0,1,0);nodes+=se.nodes;leaves+=se.leaves;fail+=se.fail;fprintf(stderr,"M=%d m=%d dirs=%zu r=%d j=%d s=%d b=%d nodes=%lld fail=%lld\n",M,m,g.dirs.size(),r,j,s,b,(long long)se.nodes,(long long)se.fail);}}}}fprintf(stderr,"TOTAL profiles=%lld nodes=%lld leaves=%lld fail=%lld\n",(long long)profiles,(long long)nodes,(long long)leaves,(long long)fail);return fail!=0;}
