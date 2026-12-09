#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <chrono>
using namespace std;
struct M { array<int,5> e{}; int u,v; };
int s,b,n,full,N,ind[12][12]; vector<pair<int,int>> edges; vector<int> incident[12]; vector<M> ms; array<int,66>A;
long long nodes=0,dead=0,pm=0,leaves=0,limit=0;
void gen(int mask, int left, int pos, M m, int em){
    if(!left){int x=mask|em; if(__builtin_popcount((unsigned)x)!=2)abort(); m.u=__builtin_ctz((unsigned)x);m.v=__builtin_ctz((unsigned)(x^(1<<m.u))); ms.push_back(m);return;}
    if(__builtin_popcount((unsigned)mask)<2*left)return;
    int u=__builtin_ctz((unsigned)mask);mask^=1<<u;
    if(__builtin_popcount((unsigned)mask)>=2*left)gen(mask,left,pos,m,em|(1<<u));
    for(int q=mask;q;q&=q-1){int v=__builtin_ctz((unsigned)q);m.e[pos]=ind[u][v];gen(mask^(1<<v),left-1,pos+1,m,em);}
}
bool visit(){
    ++nodes;if(limit&&nodes>=limit){cout<<"LIMIT "<<nodes<<" dead "<<dead<<" pm "<<pm<<" leaves "<<leaves<<endl;exit(2);}
    if(nodes%10000000==0)cerr<<"nodes "<<nodes<<" dead "<<dead<<" leaves "<<leaves<<endl;
    int covered[12]{},req[12]{}; int dom[66]{};
    for(int i=0;i<N;++i){int c=A[i];if(c>=0){auto [u,v]=edges[i];covered[u]|=1<<c;covered[v]|=1<<c;}else dom[i]=full;}
    for(auto &m:ms){int mask=0;bool valid=true;for(int j=0;j<s;++j){int c=A[m.e[j]];if(c<0||(mask>>c&1)){valid=false;break;}mask|=1<<c;}if(!valid)continue;int u=m.u,v=m.v,e=ind[u][v],unused=full^mask;
        if(A[e]>=0){if(unused>>A[e]&1){++pm;return false;}}else dom[e]&=mask;
        req[u]|=unused;req[v]|=unused;
    }
    int bestN=100,bestC=-1,best[12];
    for(int u=0;u<n;++u){for(int q=req[u]&~covered[u];q;q&=q-1){int c=__builtin_ctz((unsigned)q),cnt=0,cand[12];for(int e:incident[u])if(dom[e]>>c&1)cand[cnt++]=e;
        if(!cnt){++dead;return false;}
        if(cnt<bestN){bestN=cnt;bestC=c;copy(cand,cand+cnt,best);}
    }}
    if(bestC<0){++leaves;cout<<"LEAF nodes="<<nodes<<" edges:";for(int i=0;i<N;++i)if(A[i]>=0)cout<<" "<<edges[i].first<<","<<edges[i].second<<":"<<A[i];cout<<endl;return true;}
    for(int j=0;j<bestN;++j){int e=best[j];A[e]=bestC;if(visit())return true;A[e]=-1;}
    return false;
}
int main(int argc,char**argv){if(argc<3)return 1;s=atoi(argv[1]);b=atoi(argv[2]);if(argc>3)limit=atoll(argv[3]);if(s<1||s>5||b<1||b>9||b<s)return 1;n=2*s+2;full=(1<<b)-1;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){ind[i][j]=ind[j][i]=edges.size();incident[i].push_back(edges.size());incident[j].push_back(edges.size());edges.emplace_back(i,j);}N=edges.size();gen((1<<n)-1,s,0,M{},0);A.fill(-1);for(int i=0;i<s;++i)A[ind[2*i][2*i+1]]=i;
    auto t=chrono::steady_clock::now();bool result=visit();cout<<"s="<<s<<" b="<<b<<" n="<<n<<" matchings="<<ms.size()<<" nodes="<<nodes<<" dead="<<dead<<" pm="<<pm<<" leaves="<<leaves<<" result="<<result<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;return result?3:0;}
