#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std; using U=uint32_t;
const unsigned char M[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};const int IV[4]={0,1,3,2};
inline U scale(U x,int c){U y=((x&0xAAAAAAAAu)>>1)|(((x&0x55555555u)<<1)^(x&0xAAAAAAAAu));return c==0?0:c==1?x:c==2?y:y^x;}
inline int deg(U x){return x? (31-__builtin_clz(x))/2:-1;}
inline U pmul(U x,U y){U z=0;while(y){z^=scale(x,y&3);y>>=2;x<<=2;}return z;}
inline U rem(U x,U f){int n=deg(f);int c=IV[(f>>(2*n))&3];while(deg(x)>=n){int d=deg(x);x^=scale(f, M[c][(x>>(2*d))&3])<<(2*(d-n));}return x;}
inline U gcdp(U a,U b){while(b){U c=rem(a,b);a=b;b=c;}return a;}
inline U fmul(U a,U b,U f){U z=0;int n=deg(f);while(b){z^=scale(a,b&3);b>>=2;a<<=2;if(a>>(2*n))a^=scale(f,a>>(2*n));}return z;}
bool irred(U f){int n=deg(f);if(!(f&3))return false;U x=4;for(int k=1;k<=n;k++){x=fmul(x,x,f);x=fmul(x,x,f);if(k<=n/2 && n%k==0 && gcdp(f,x^4)>3)return false;}return x==4;}
U bitmask[4], compressmask; vector<unsigned char> D(1u<<22);
inline U minorkey(U v){return _pext_u32(v,compressmask);}
void prepare(){for(int i=0;i<4;i++){for(int k=0;k<16;k++)if((k>>i)&1)bitmask[i]|=3u<<(2*k);}for(int k=0;k<16;k++)if(__builtin_popcount(k)<=2)compressmask|=3u<<(2*k);
    // Enumerate all 4^12 zero-diagonal matrices; expansion is characteristic 2.
    int a[4][4]{}; vector<pair<int,int>> off;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)off.push_back({i,j});
    for(U code=0;code<(1u<<24);code++){
        U tmp=code;for(auto [i,j]:off){a[i][j]=tmp&3;tmp>>=2;}U v=0;int p[4][4]{};
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){p[i][j]=M[a[i][j]][a[j][i]];v|=U(p[i][j])<<(2*(15^(1<<i)^(1<<j)));}
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){int c=M[M[a[i][j]][a[j][k]]][a[k][i]]^M[M[a[i][k]][a[k][j]]][a[j][i]];v|=U(c)<<(2*(15^(1<<i)^(1<<j)^(1<<k)));}
        int det=M[p[0][1]][p[2][3]]^M[p[0][2]][p[1][3]]^M[p[0][3]][p[1][2]];
        // Six directed Hamilton cycles starting at vertex 0.
        for(int i=1;i<4;i++)for(int j=1;j<4;j++)if(i!=j){int k=6-i-j;det^=M[M[M[a[0][i]][a[i][j]]][a[j][k]]][a[k][0]];}
        v|=det;D[minorkey(v)]=1;
    }
    cerr<<"determinant signatures "<<count(D.begin(),D.end(),1)<<"\n";
}
inline bool canDet(U v){if(!v)return false;int k=__builtin_ctz(v)/2;int c=(v>>(2*k))&3;v=scale(v,IV[c]);int rev=15^k;
    for(int i=0;i<4;i++)if(rev&(1<<i)){int sh=2<<i;U hi=bitmask[i];v=((v&hi)>>sh)|((v&~hi)<<sh);}
    for(int i=0;i<4;i++){int c=(v>>(2*(15^(1<<i))))&3;v^=scale((v&bitmask[i])>>(2<<i),c);}return D[minorkey(v)];
}
struct Family{U b[16]{},l[16]{};vector<U> ker,span{0};int rank=0;array<pair<U,U>,4> p;
Family(array<pair<U,U>,4> P):p(P){for(int j=0;j<16;j++){U w=1,v=1u<<(2*j);for(int i=0;i<4;i++)w=pmul(w,(j>>i)&1?p[i].second:p[i].first);while(w){int d=deg(w);if(!b[d]){int c=IV[(w>>(2*d))&3];b[d]=scale(w,c);l[d]=scale(v,c);rank++;break;}int c=(w>>(2*d))&3;w^=scale(b[d],c);v^=scale(l[d],c);}if(!w)ker.push_back(v);}for(auto k:ker){int n=span.size();for(int c=1;c<4;c++)for(int i=0;i<n;i++)span.push_back(span[i]^scale(k,c));}}
U lift(U f){U v=0;while(f){int d=deg(f);if(!b[d])throw runtime_error("not surjective");int c=(f>>(2*d))&3;f^=scale(b[d],c);v^=scale(l[d],c);}return v;}
bool rationalGood(){for(U v:span)if(canDet(v))return false;return true;}
bool goodAt(U f){int n=deg(f);vector<U> v;for(int j=0;j+n<rank;j++)v.push_back(lift(f<<(2*j)));for(int k=0;k<(int)v.size();k++){int N=1<<(2*((int)v.size()-k-1));for(int j=0;j<N;j++){U w=v[k];int c=j;for(int i=k+1;i<(int)v.size();i++){w^=scale(v[i],c&3);c>>=2;}for(U x:span)if(canDet(x^w))return false;}}return true;}
};
int main(int argc,char**argv){prepare();int n=argc>1?atoi(argv[1]):10;U start=argc>2?stoul(argv[2]):0,end=argc>3?stoul(argv[3]):(1u<<(2*n));array<pair<U,U>,4> p={{{1,4},{1,16},{92,195},{2196,2613}}};Family F(p);cerr<<"rank "<<F.rank<<" kernel "<<F.ker.size()<<" span "<<F.span.size()<<" good rational "<<F.rationalGood()<<"\n";assert(F.rank==12&&F.rationalGood());long good=0,irreducibles=0;auto t0=chrono::steady_clock::now();for(U x=start;x<end;x++){if(!(x&3))continue;U f=(1u<<(2*n))|x;if(!F.goodAt(f))continue;good++;if(irred(f)){irreducibles++;cout<<"WITNESS modulus "<<f<<" code "<<x<<"\n"<<flush;}if(good<20)cerr<<"good polynomial "<<f<<" irred "<<irred(f)<<"\n";}cerr<<"all candidates "<<(end-start)<<" good "<<good<<" irreducible "<<irreducibles<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";}
