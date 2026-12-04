#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <immintrin.h>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;using L=uint64_t;constexpr U Q=1u<<28,N=Q-1,MOD=Q|9;constexpr int M=65535;
inline U mul(U a,U b){L p=(L)_mm_cvtsi128_si64(_mm_clmulepi64_si128(_mm_cvtsi64_si128(a),_mm_cvtsi64_si128(b),0));L h=p>>28,z=(p&N)^h^(h<<3);h=z>>28;return (z&N)^h^(h<<3);}
U pw(U a,U e){U z=1;while(e){if(e&1)z=mul(z,a);a=mul(a,a);e>>=1;}return z;}
U inv(U a){assert(a);return pw(a,N-1);}
int pc[65536],rot[65536],mn[65536];U G[8][16],T[5][5][8][8];
void masks(){for(int m=0;m<=M;m++){pc[m]=__builtin_popcount((unsigned)m);rot[m]=(m&49152)|(((m&16383)<<1)&16383)|((m>>13)&1);}for(int m=0;m<=M;m++){int z=m;mn[m]=z;for(int j=1;j<14;j++){z=rot[z];mn[m]=min(mn[m],z);}}}
inline bool rank8(U a[8][8]){for(int j=0;j<8;j++){int r=j;while(r<8&&!a[r][j])r++;if(r==8)return false;if(r!=j)for(int k=j;k<8;k++)swap(a[r][k],a[j][k]);U p=a[j][j];for(r=j+1;r<8;r++)if(a[r][j]){U x=a[r][j];for(int k=j+1;k<8;k++)a[r][k]=mul(p,a[r][k])^mul(x,a[j][k]);}}return true;}
bool setup(const array<U,8>& seed){assert(pw(2,N)==1);for(U p:{3,5,29,43,113,127})assert(pw(2,N/p)!=1);for(int i=0;i<8;i++){U x=seed[i];for(int j=0;j<14;j++){G[i][j]=x;x=mul(mul(x,x),mul(x,x));}G[i][14]=(i==0);G[i][15]=(i==1);}for(int m=0;m<=M;m++)if(pc[m]==8){U A[8][8];int j=0;for(int s=m;s;s&=s-1){int c=__builtin_ctz((unsigned)s);for(int i=0;i<8;i++)A[i][j]=G[i][c];j++;}if(!rank8(A))return false;}for(int j=0;j<8;j++){int r=j;while(r<8&&!G[r][j])r++;assert(r<8);for(int k=0;k<16;k++)swap(G[r][k],G[j][k]);U p=inv(G[j][j]);for(int k=0;k<16;k++)G[j][k]=mul(G[j][k],p);for(int i=0;i<8;i++)if(i!=j&&G[i][j]){U x=G[i][j];for(int k=0;k<16;k++)G[i][k]^=mul(x,G[j][k]);}}U w=pw(2,N/3),w2=w^1;assert(mul(w,w)==w2);U u[]={1,0,1,1,1},v[]={0,1,1,w,w2};for(int c=0;c<5;c++)for(int d=0;d<5;d++)for(int i=0;i<8;i++)for(int j=0;j<8;j++)T[c][d][i][j]=mul(mul(u[c],v[d])^mul(v[c],u[d]),G[j][i+8]);return true;}
inline bool test(int* col){U A[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)A[i][j]=T[col[i+8]][col[j]][i][j];return rank8(A);}
inline bool testm(const array<int,5>& m){int col[16];for(int c=0;c<5;c++)for(int z=m[c];z;z&=z-1)col[__builtin_ctz((unsigned)z)]=c;if(!test(col))return false;if(m[3]){for(int i=0;i<16;i++)if(col[i]>=3)col[i]=7-col[i];if(!test(col))return false;}return true;}
// Distinct traversal: the first block contains vertex 0, and later blocks
// contain the least uncovered vertex.  Canonicalize by the smallest sorted
// sequence of masks under Frobenius, not the largest-block search anchor.
bool canonical(array<int,5> m){
    sort(m.begin(),m.end());int a=0;
    for(int z:m)if(z){a=z;break;}
    for(int z:m)if(z&&mn[z]<a)return false;
    auto t=m;for(int j=1;j<14;j++){
        bool possible=false;for(int&z:t){z=rot[z];if(z==a)possible=true;}
        if(possible){auto y=t;sort(y.begin(),y.end());if(y<m)return false;}
    }
    return true;
}
int main(int argc,char**argv){
    masks(); const array<U,8> seed={228458774,107722904,126678104,60460246,182368418,108947327,238864630,145915885};
    if(!setup(seed)){cerr<<"MDS fail\n";return 1;}
    int shards=argc>1?atoi(argv[1]):1,shard=argc>2?atoi(argv[2]):0;
    assert(shards>0&&shard>=0&&shard<shards);
    long long n3=0,n4=0,n5=0,all3=0,all4=0,all5=0;
    atomic<bool> bad(false);
    #pragma omp parallel for schedule(dynamic,8) reduction(+:n3,n4,n5,all3,all4,all5)
    for(int a=1;a<=M;a+=2){
        if(a%shards!=shard||pc[a]>7||bad.load())continue;
        int R=M^a,lo=R&-R;
        for(int b=R;b;b=(b-1)&R){
            if(!(b&lo)||pc[b]>7)continue;int S=R^b;if(!S)continue;int lo2=S&-S;
            for(int c=S;c;c=(c-1)&S){
                if(!(c&lo2)||pc[c]>7)continue;int V=S^c;
                if(!V){all3++;if(canonical({a,b,c,0,0})){n3++;if(!testm({a,b,c,0,0}))bad=true;}continue;}
                int lo3=V&-V;
                for(int d=V;d;d=(d-1)&V){
                    if(!(d&lo3)||pc[d]>7)continue;int e=V^d;if(pc[e]>7)continue;
                    if(e)all5++;else all4++;
                    if(!canonical({a,b,c,d,e}))continue;
                    if(e)n5++;else n4++;
                    if(!testm({a,b,c,d,e}))bad=true;
                }
            }
        }
    }
    cout<<"q4 shard="<<shard<<"/"<<shards<<" all="<<all3<<","<<all4<<","<<all5<<" orbits="<<n3<<","<<n4<<","<<n5<<" "<<(bad?"FAIL":"PASS")<<"\n";
    if(shards==1){assert(all3==4458168&&all4==155081641&&all5==1069728660);assert(n3==318581&&n4==11078554&&n5==76412902);}
    return bad?1:0;
}
