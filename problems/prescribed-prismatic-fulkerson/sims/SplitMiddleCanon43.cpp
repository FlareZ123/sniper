#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <random>
#include <vector>
using namespace std;using M=uint32_t;
int r,m,p,q;M full,T;vector<M> rare;
vector<vector<int>> paths(const vector<pair<int,int>>&pairs,vector<int> s,vector<int> e,int L,int off){
    int h=s.size(),k=pairs.size();assert(h==int(e.size())&&h+k==r&&h>=1&&h<=2);
    vector<vector<int>>ret;vector<int> perm(k);iota(perm.begin(),perm.end(),0);
    do{for(int mask=0;mask<(1<<k);mask++)for(int sw=0;sw<(h==2?2:1);sw++)for(int z=0;z<(h==2?k+1:1);z++){
        vector<int>w(L,-1);int v=s[0],j=0;for(int i=0;i<k;i++){
            if(h==2&&i==z){w[v]=w[e[sw]]=off+j++;v=s[1];}
            auto [a,b]=pairs[perm[i]];if(mask>>i&1)swap(a,b);w[v]=w[a]=off+j++;v=b;
        }if(h==2&&z==k){w[v]=w[e[sw]]=off+j++;v=s[1];}w[v]=w[e[h==2?(sw^1):0]]=off+j++;assert(j==r);ret.push_back(move(w));
    }}while(next_permutation(perm.begin(),perm.end()));return ret;
}
struct Family{vector<vector<int>>R,B;vector<int>base;array<int,4>a,c;};
bool family(array<int,4>a,array<int,4>c,Family&out){
    int L=4*r+4;vector<pair<int,int>> pairs[2];vector<int> stubs[2][2];int count[2][2]={};int marker[4]={0,0,1,1};vector<int>base(L,-1);int z=0;
    for(int i=0;i<4;i++){base[z++]=2*r+marker[i];int u=marker[i],v=marker[(i+1)%4],len=2*a[i],f=c[i],g=f^(a[i]&1);count[u][f]++;count[v][g]++;
        if(!len){assert(u!=v);continue;}
        stubs[f][u].push_back(z);stubs[g][v].push_back(z+len-1);for(int j=1;j<len-1;j+=2)pairs[f^(((j+1)/2)&1)].push_back({z+j,z+j+1});z+=len;
    }assert(z==L);
    for(int i=0;i<2;i++)for(int j=0;j<2;j++)if(count[i][j]!=2)return false;
    for(int i=0;i<2;i++)if(stubs[i][0].empty()||stubs[i][0].size()!=stubs[i][1].size()||pairs[i].size()+stubs[i][0].size()!=r)return false;
    out={paths(pairs[0],stubs[0][0],stubs[0][1],L,0),paths(pairs[1],stubs[1][0],stubs[1][1],L,r),base,a,c};return true;
}
void adjacency(const vector<int>&w,M*A){int left[32],right[32];fill(left,left+m,-1);for(int i=0;i<2*m;i++)if(left[w[i]]<0)left[w[i]]=i;else right[w[i]]=i;fill(A,A+m,0);for(int i=0;i<m;i++)for(int j=0;j<i;j++)if((left[i]<left[j]&&left[j]<right[i]&&right[i]<right[j])||(left[j]<left[i]&&left[i]<right[j]&&right[j]<right[i]))A[i]|=1u<<j,A[j]|=1u<<i;}
int root(int*p,int a){while(a!=p[a]){a=p[a]=p[p[a]];}return a;}void join(int*p,int a,int b){p[root(p,a)]=root(p,b);}
int test(const vector<int>&w,const M*A){M O=0;for(int i=0;i<m;i++)if(__builtin_parity(A[i]))O|=1u<<i;
    if(A[p]>>q&1)return 0;
    for(M W:rare){M d=0;for(M x=W;x;x&=x-1)d^=A[__builtin_ctz(x)];if((W&(O^d))!=(W&T))continue;
        int p0[32],p1[32],seq[64],N=0;for(int i=0;i<m;i++)p0[i]=p1[i]=i;for(int v:w)if(!(W>>v&1))seq[N++]=v;if(!N)continue;for(int i=0;i<N;i+=2){join(p0,seq[i],seq[i+1]);join(p1,seq[i+1],seq[(i+2)%N]);}
        M rhs=(T^d)&~W,s0=0,s1=0;for(M x=rhs;x;x&=x-1){int v=__builtin_ctz(x);s0^=1u<<root(p0,v);s1^=1u<<root(p1,v);}if(!s0&&!s1)return __builtin_popcount(W);
    }return -1;
}
bool literal(const M*A){M O=0;for(int i=0;i<m;i++)if(__builtin_parity(A[i]))O|=1u<<i;vector<M> odd(1u<<m);for(M S=1;S<=full;S++)odd[S]=A[__builtin_ctz(S)]^odd[S&(S-1)];for(M S=1;S<=full;S++)odd[S]&=S;for(M X=1;X<=full;X+=2){M YZ=full^X;if(!YZ)continue;for(M Y=YZ;Y;Y=(Y-1)&YZ){if(!(Y&-YZ))continue;if((O^odd[X]^odd[Y]^odd[YZ^Y])==T)return true;}}return false;}
bool internal_interval(const vector<int>&w){for(M S=1;S<(1u<<(2*r));S++){if(__builtin_popcount(S&((1u<<r)-1))!=__builtin_popcount(S>>r))continue;int R=0,B=0;bool ok=true;for(int i=0;i<2*m;i++){int u=w[i],v=w[(i+1)%(2*m)];if(bool(S>>u&1)==bool(S>>v&1))continue;if(u>=2*r||v>=2*r||(u<r)!=(v<r)){ok=false;break;}if(u<r)R++;else B++;}if(ok&&R==2&&B==2)return true;}return false;}
bool canonical(array<int,4>a,array<int,4>c){
    array<int,8> orig;for(int i=0;i<4;i++){orig[i]=a[i];orig[4+i]=c[i];}
    for(int u=0;u<4;u++)for(int rev=0;rev<2;rev++)for(int sw=0;sw<2;sw++){
        auto A=a,C=c;if(u&1)C[0]^=A[0]&1;if(u&2)C[2]^=A[2]&1;
        if(rev){for(int i=0;i<4;i++)C[i]^=A[i]&1;swap(A[1],A[3]);swap(C[1],C[3]);}
        if(sw){swap(A[0],A[2]);swap(A[1],A[3]);swap(C[0],C[2]);swap(C[1],C[3]);}
        if(C[0])for(int i=0;i<4;i++)C[i]^=1;
        array<int,8> z;for(int i=0;i<4;i++){z[i]=A[i];z[4+i]=C[i];}if(z<orig)return false;
    }return true;
}
int main(int argc,char**argv){r=atoi(argv[1]);m=2*r+2;assert(r>=1&&m<=24);p=2*r;q=p+1;T=(1u<<p)|(1u<<q);full=(1u<<m)-1;
    for(M W=0;W<=full;W++)if(__builtin_popcount(W)<=m/3)rare.push_back(W);sort(rare.begin(),rare.end(),[](M a,M b){return __builtin_popcount(a)<__builtin_popcount(b);});
    uint64_t limit=argc>2?atoll(argv[2]):0;mt19937_64 rng(43);uint64_t cases=0,neg=0,twins=0,irr=0,patterns=0,assigned=0;uint64_t hist[32]={};
    for(int a=1;a<2*r;a++)for(int b=0;b<=2*r-a-1;b++)for(int c=1;c<=2*r-a-b;c++){int d=2*r-a-b-c;
        // Swap marker labels: A<->C and B<->D; first positive gap A starts red by layer exchange.
        if(a>c||(a==c&&b>d))continue;
        for(int mask=0;mask<8;mask++){array<int,4> aa={a,b,c,d},cc={0,mask&1,(mask>>1)&1,(mask>>2)&1};if(!canonical(aa,cc))continue;Family f;if(!family(aa,cc,f))continue;patterns++;if(argc>4&&(patterns-1)%atoi(argv[3])!=atoi(argv[4]))continue;assigned++;
            uint64_t total=(uint64_t)f.R.size()*f.B.size(),samples=limit?min(limit,total):total;
            for(uint64_t j=0;j<samples;j++){uint64_t idx=samples<total?rng()%total:j;const auto&R=f.R[idx/f.B.size()];const auto&B=f.B[idx%f.B.size()];vector<int>w=f.base;for(int i=0;i<2*m;i++)if(w[i]<0)w[i]=max(R[i],B[i]);M A[32];adjacency(w,A);int v=test(w,A);cases++;if((v<0&&m<=16)||cases%100003==0){if(m<=16)assert((v>=0)==literal(A));}if(v>=0){hist[v]++;continue;}neg++;bool twin=A[p]==A[q];twins+=twin;bool in=internal_interval(w);irr+=!in;if(neg<=20||!in){printf("NEG r=%d a=%d,%d,%d,%d col=%d twin=%d internal=%d word",r,a,b,c,d,mask,twin,in);for(int v:w)printf(" %d",v);puts("");fflush(stdout);}}
        }
        if(assigned%5==0)fprintf(stderr,"r=%d patterns=%llu cases=%llu bad=%llu irreducible_candidate=%llu twins=%llu\n",r,(unsigned long long)patterns,(unsigned long long)cases,(unsigned long long)neg,(unsigned long long)irr,(unsigned long long)twins);
    }
    printf("RESULT r=%d patterns=%llu assigned=%llu cases=%llu bad=%llu irreducible_candidate=%llu twins=%llu hist",r,(unsigned long long)patterns,(unsigned long long)assigned,(unsigned long long)cases,(unsigned long long)neg,(unsigned long long)irr,(unsigned long long)twins);for(int i=0;i<32;i++)if(hist[i])printf(" %d:%llu",i,(unsigned long long)hist[i]);puts("");
}
