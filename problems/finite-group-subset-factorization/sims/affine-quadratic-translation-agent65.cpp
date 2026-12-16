// Exact exclusion of degree <=2 projected middle translations in the pure-left
// balanced AGL(1,128) x C2 architecture. C++17, no external dependencies.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <cstdlib>
using namespace std;
constexpr int Q=127;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&128)a^=131;}return c;}
int trace(int a){int r=0;for(int k=0;k<7;k++){r^=a;a=mul(a,a);}if(r>1)abort();return r;}
array<array<uint8_t,128>,128> M;
array<uint8_t,128> T{},R{};
array<int,Q> pw,lg;
int inv(int a){if(!a)abort();return pw[(Q-lg[a-1])%Q];}
int gamma(int d){return pw[(Q-d)%Q];}
struct Eq {
    unsigned p[14]{};
    bool add(unsigned mask,int rhs){unsigned x=mask|(unsigned(rhs)<<14);while(x&16383){int k=__builtin_ctz(x);if(!p[k]){p[k]=x;return true;}x^=p[k];}return !x;}
    unsigned free_mask()const{unsigned a=0;for(int k=0;k<14;k++)if(!p[k])a|=1u<<k;return a;}
    unsigned solve(unsigned a)const{for(int k=13;k>=0;k--)if(p[k]&&((p[k]>>14)^__builtin_parity((p[k]&16383)&a)))a|=1u<<k;return a;}
};
struct Hard {array<unsigned,4> c;array<int,4> b;};
long long tested=0,linear_ok=0,solutions=0,odd=0;
bool possible(const array<uint8_t,128>&F,int f,const array<int,3>&d){
    ++tested; Eq eq; vector<Hard> hard;
    int a=gamma(d[0]),b=gamma(d[1]),c=gamma(d[2]);
    int g[4]={1,b,c,M[b][c]};
    for(int x=1;x<128;x++){
        int fx=M[f][x];if(T[fx])continue; // Tr(f*x)=0
        array<unsigned,4> coef={0,R[fx],unsigned(R[fx])<<7,unsigned(R[M[fx][c]])|(unsigned(R[fx])<<7)};
        array<int,4> base;int active[4],m=0;
        for(int p=0;p<4;p++){
            int t=M[g[p]][x];base[p]=T[M[f][F[t]]];
            if(base[p]==T[M[f][F[M[a][t]]]])active[m++]=p;
        }
        if(!m)continue;
        if(m&1){++odd;return false;}
        if(m==2){int i=active[0],j=active[1];if(!eq.add(coef[i]^coef[j],1^base[i]^base[j]))return false;}
        else{
            if(!eq.add(coef[0]^coef[1]^coef[2]^coef[3],base[0]^base[1]^base[2]^base[3]))return false;
            hard.push_back({coef,base});
        }
    }
    ++linear_ok;
    unsigned fm=eq.free_mask(),z=fm;
    for(;;){unsigned v=eq.solve(z);bool ok=true;for(const auto&h:hard){int count=0;for(int j=0;j<4;j++)count+=h.b[j]^__builtin_parity(h.c[j]&v);if(count!=2){ok=false;break;}}
        if(ok){++solutions;return true;}if(!z)break;z=(z-1)&fm;
    }
    return false;
}
array<uint8_t,128> inverse_rhs(const array<int,3>&d){
    array<int,Q>b;for(int h=0;h<Q;h++){int x=pw[h];b[h]=T[x]?x:0;}
    int total=0;for(int x:b)total^=x;if(total)abort();
    // Invert each cyclic difference on the zero-sum subspace.
    for(int k:d){array<int,Q> c{};int h=0,s=0;for(int j=1;j<Q;j++){int prev=h;h=(h+k)%Q;c[h]=c[prev]^b[h];s^=c[h];}if((c[0]^c[Q-k])!=b[0])abort();for(int&x:c)x^=s;b=c;}
    array<uint8_t,128> F{};for(int h=0;h<Q;h++)F[pw[h]]=b[h];
    // Directly verify K F(t)=t Tr(t) at every field point.
    for(int h=0;h<Q;h++){int z=0;for(int e=0;e<8;e++){int j=0;for(int k=0;k<3;k++)if(e>>k&1)j+=d[k];z^=F[pw[(h+2*Q+Q-j)%Q]];}if(z!=(T[pw[h]]?pw[h]:0))abort();}
    return F;
}
int main(int argc,char**argv){
    for(int a=0;a<128;a++){T[a]=trace(a);for(int b=0;b<128;b++)M[a][b]=mul(a,b);}
    for(int a=0;a<128;a++)for(int k=0;k<7;k++)R[a]|=T[M[a][1<<k]]<<k;
    pw[0]=1;for(int i=1;i<Q;i++)pw[i]=mul(pw[i-1],2);if(set<int>(pw.begin(),pw.end()).size()!=Q||mul(pw.back(),2)!=1)abort();for(int i=0;i<Q;i++)lg[pw[i]-1]=i;
    // Each generator can be inverted while moving a fixed multiplier to the right.
    // Thus enumerate all signed representatives 1<=d1<d2<d3<=63, with every order.
    int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):64;
    long long triples=0,orders=0;
    for(int a=lo;a<hi;a++)for(int b=a+1;b<=63;b++)for(int c=b+1;c<=63;c++){
        array<int,3>d={a,b,c};set<int> J;for(int e=0;e<8;e++){int j=0;for(int k=0;k<3;k++)if(e>>k&1)j+=d[k];J.insert(j%Q);}if(J.size()!=8)continue;++triples;
        auto F=inverse_rhs(d);int k1=1;for(int j:d)k1=M[k1][1^gamma(j)];int ki=inv(k1);if(M[k1][ki]!=1)abort();
        do{++orders;for(int eps=0;eps<2;eps++){
            auto G=F;if(eps)for(int x=1;x<128;x++)G[x]^=M[ki][x];
            for(int f=1;f<128;f++)if(possible(G,f,d)){cerr<<"SURVIVOR "<<d[0]<<" "<<d[1]<<" "<<d[2]<<" "<<eps<<" "<<f<<"\n";return 1;}
        }}while(next_permutation(d.begin(),d.end()));
    }
    cout<<"PASS triples="<<triples<<" orders="<<orders<<" tested="<<tested<<" linear_ok="<<linear_ok<<" survivors="<<solutions<<" odd="<<odd<<"\n";
    if(lo==1&&hi==64&&triples!=38430)abort();
}
