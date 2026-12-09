#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using M=uint32_t;
int m,r;M full,mark;
vector<M> rare;
vector<vector<int>> paths(const vector<pair<int,int>>&pairs,vector<int> stubs,int n,int off){
    assert(stubs.size()==2);int k=pairs.size();assert(k==r-1);vector<vector<int>> ret;vector<int> perm(k);iota(perm.begin(),perm.end(),0);
    do{for(int mask=0;mask<(1<<k);mask++){
        vector<int>w(n,-1);int v=stubs[0];for(int i=0;i<k;i++){auto [a,b]=pairs[perm[i]];if(mask>>i&1)swap(a,b);w[v]=w[a]=off+i;v=b;}w[v]=w[stubs[1]]=off+k;ret.push_back(move(w));
    }}while(next_permutation(perm.begin(),perm.end()));return ret;
}
struct Family{vector<vector<int>> R,B;int a,t;};
Family family(int a,int t){
    const int L=4*r+2; vector<pair<int,int>> pairs[2];vector<int> stubs[2];
    for(int arc=0;arc<2;arc++){int len=arc?4*r-2*a:2*a, start=arc?2*a+2:1, color=arc?t:0;
        stubs[color].push_back(start);for(int i=1;i<len-1;i+=2){int c=color^(((i+1)/2)&1);pairs[c].push_back({start+i,start+i+1});}stubs[color^((len/2)&1)].push_back(start+len-1);
    }
    return {paths(pairs[0],stubs[0],L,0),paths(pairs[1],stubs[1],L,r),a,t};
}
void adjacency(const vector<int>&w,M*A){int left[32],right[32];fill(left,left+m,-1);for(int i=0;i<2*m;i++)if(left[w[i]]<0)left[w[i]]=i;else right[w[i]]=i;fill(A,A+m,0);for(int i=0;i<m;i++)for(int j=0;j<i;j++)if((left[i]<left[j]&&left[j]<right[i]&&right[i]<right[j])||(left[j]<left[i]&&left[i]<right[j]&&right[j]<right[i]))A[i]|=1u<<j,A[j]|=1u<<i;}
int root(int*p,int a){while(a!=p[a]){a=p[a]=p[p[a]];}return a;}void join(int*p,int a,int b){p[root(p,a)]=root(p,b);}
M badpairs(const vector<int>&w,const M*A){
    M O=0;for(int i=0;i<m;i++)if(__builtin_parity(A[i]))O|=1u<<i;
    M bad=full^mark;bad&=~A[m-1]; // adjacent pairs have a general theorem
    for(M W:rare){if(!bad)break;M d=0;for(M x=W;x;x&=x-1)d^=A[__builtin_ctz(x)];M delta=W&(O^d),ok=bad;
        // delta is the required marked set on W.
        if(bool(delta&mark)!=bool(W&mark))continue;
        M z=delta&~mark;if(z){if(z&(z-1))continue;ok&=z;}else ok&=~W;
        if(!ok)continue;
        int p0[32],p1[32],seq[64],N=0;for(int i=0;i<m;i++)p0[i]=p1[i]=i;
        for(int v:w)if(!(W>>v&1))seq[N++]=v;
        if(!N)continue;for(int i=0;i<N;i+=2){join(p0,seq[i],seq[i+1]);join(p1,seq[i+1],seq[(i+2)%N]);}
        M C0[32]={},C1[32]={};for(M s=full^W;s;s&=s-1){int v=__builtin_ctz(s);C0[root(p0,v)]|=1u<<v;C1[root(p1,v)]|=1u<<v;}
        for(int i=0;i<m;i++){for(M C:{C0[i],C1[i]}){if(!C)continue;bool x=__builtin_parity(C&d)^bool(C&mark);if(x)ok&=C;else ok&=~C;}if(!ok)break;}
        bad&=~ok;
    }return bad;
}
// independent literal oracle for every negative (and sampled positives).
M literal(const M*A){M O=0;for(int i=0;i<m;i++)if(__builtin_parity(A[i]))O|=1u<<i;vector<M> odd(1u<<m);for(M S=1;S<=full;S++)odd[S]=A[__builtin_ctz(S)]^odd[S&(S-1)];for(M S=1;S<=full;S++)odd[S]&=S;M bad=full^mark;for(M X=1;X<=full&&bad;X+=2){M YZ=full^X;if(!YZ)continue;for(M Y=YZ;Y;Y=(Y-1)&YZ){if(!(Y&-YZ))continue;M T=O^odd[X]^odd[Y]^odd[YZ^Y];if((T&mark)&&__builtin_popcount(T)==2)bad&=~T;}}return bad;}
// Is a proper nonempty chord subset, avoiding p and the marker, a union of arcs with
// only four F0 boundary edges, two of each layer? Such a cut gives a common interval
// in every glued full prism, so it cannot occur in an irreducible one.
bool internal_interval(const vector<int>&w,int a,int p){
    int n=w.size();vector<pair<int,int>> F; // cuttable edges between same layer, excluding boundary marker gaps.
    for(int j=0;j<n;j++){int u=w[j],v=w[(j+1)%n];if(u==m-1||v==m-1)continue;if((u<r)==(v<r))F.push_back({j,u<r?0:1});}
    for(M S=1;S<mark;S++){if(S>>p&1)continue;if(__builtin_popcount(S&( (1u<<r)-1))!=__builtin_popcount(S>>r))continue;
        int R=0,B=0;bool ok=true;for(int i=0;i<n;i++){int u=w[i],v=w[(i+1)%n];if(bool(S>>u&1)==bool(S>>v&1))continue;if(u==m-1||v==m-1){ok=false;break;}if((u<r)!=(v<r)){ok=false;break;}if(u<r)R++;else B++;}if(ok&&R==2&&B==2)return true;
    }return false;
}
int main(int argc,char**argv){r=atoi(argv[1]);m=2*r+1;assert(m<=23);full=(1u<<m)-1;mark=1u<<(m-1);
    for(M W=0;W<=full;W++)if(__builtin_popcount(W)<=m/3)rare.push_back(W);
    sort(rare.begin(),rare.end(),[](M a,M b){return __builtin_popcount(a)<__builtin_popcount(b);});
    uint64_t limit=argc>2?atoll(argv[2]):0;mt19937_64 rng(43);uint64_t cases=0,neg=0,prime=0,twins=0,irr=0;
    for(int a=1;a<=r;a++)for(int t=0;t<2;t++){if(!(a&1)&&t==0)continue;auto f=family(a,t);uint64_t total=(uint64_t)f.R.size()*f.B.size(),samples=limit?min(limit,total):total;fprintf(stderr,"family r=%d a=%d t=%d layer=%zu diagrams=%llu\n",r,a,t,f.R.size(),(unsigned long long)samples);
        for(uint64_t j=0;j<samples;j++){uint64_t idx=limit&&samples<total?rng()%total:j;const auto&R=f.R[idx/f.B.size()];const auto&B=f.B[idx%f.B.size()];vector<int>w(m*2);for(int i=0;i<2*m;i++){w[i]=max(R[i],B[i]);if(w[i]<0)w[i]=m-1;}M A[32];adjacency(w,A);M bad=badpairs(w,A);cases++;if((bad&&m<=15)||cases%100003==0){if(m<=15)assert(bad==literal(A));}for(M X=bad;X;X&=X-1){int p=__builtin_ctz(X);neg++;bool twin=A[p]==A[m-1];twins+=twin;bool in=internal_interval(w,a,p);irr+=!in;if(neg<=20||!in){printf("NEG r=%d a=%d t=%d p=%d twin=%d internal=%d word",r,a,t,p,twin,in);for(int v:w)printf(" %d",v);puts("");fflush(stdout);} }
        }
        fprintf(stderr,"progress cases=%llu bad=%llu irreducible_candidate=%llu twins=%llu\n",(unsigned long long)cases,(unsigned long long)neg,(unsigned long long)irr,(unsigned long long)twins);
    }
    printf("RESULT r=%d cases=%llu bad=%llu irreducible_candidate=%llu twins=%llu\n",r,(unsigned long long)cases,(unsigned long long)neg,(unsigned long long)irr,(unsigned long long)twins);
}
