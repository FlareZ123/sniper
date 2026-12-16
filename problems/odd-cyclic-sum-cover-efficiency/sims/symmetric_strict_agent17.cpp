#include <algorithm>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=__uint128_t;
int N,n,k,eps;
U full,allowed,pairm[129][129],candm[129][129],bits[129];
int invs[129],a[129];
uint64_t nodes=0,leaves=0,prunes=0;
bool canon;
int fold(int v){v%=N;if(v<0)v+=N;return min(v,N-v);}
int pc(U v){return __builtin_popcountll((uint64_t)v)+__builtin_popcountll((uint64_t)(v>>64));}
int first(U v){uint64_t lo=(uint64_t)v;return lo?__builtin_ctzll(lo)+1:__builtin_ctzll((uint64_t)(v>>64))+65;}
U bit(int x){return x?U(1)<<(x-1):0;}
bool canonical(int p){
    // Lexicographic minimal prefix among maps taking a selected unit to 1.
    if(!canon)return true;
    for(int i=1;i<p;i++)if(invs[a[i]]){
        U im=0;for(int j=0;j<p;j++)im|=bit(fold(a[j]*invs[a[i]]));
        U cur=0;for(int j=0;j<p;j++)cur|=bits[a[j]];
        U diff=im^cur;
        if(diff && (im & (diff & -diff)))return false;
    }
    return true;
}
void print_sol(){vector<int> v;if(eps)v.push_back(0);for(int i=0;i<k;i++){v.push_back(a[i]);v.push_back(N-a[i]);}sort(v.begin(),v.end());cout<<"FOUND N="<<N<<" m="<<2*k+eps<<" nodes="<<nodes<<" A=";for(int x:v)cout<<x<<",";cout<<"\n";}
bool dfs(int p,int last,U cov,U avail){
    nodes++;
    int r=k-p;
    if(pc(avail)<r)return false;
    int missing=n-pc(cov);
    if(missing>r*(2*p+r-1+eps)){prunes++;return false;}
    if(!r){if(cov==full){print_sol();return true;}return false;}
    if(r==1){
        U miss=full^cov,c=avail;
        while(miss && c){int y=first(miss);miss&=miss-1;U b=eps?bits[y]:0;for(int i=0;i<p;i++)b|=candm[a[i]][y];c&=b;}
        if(c){a[p]=first(c);leaves++;print_sol();return true;}
        return false;
    }
    while(pc(avail)>=r){
        int x=first(avail);avail&=avail-1;a[p]=x;
        if(!canonical(p+1))continue;
        U c=cov|(eps?bits[x]:0);for(int j=0;j<p;j++)c|=pairm[x][a[j]];
        if(dfs(p+1,x,c,avail))return true;
    }
    return false;
}
int main(int argc,char**argv){
    if(argc<3){cerr<<"usage: N odd, m, [canonical 0/1]\n";return 2;}
    N=atoi(argv[1]);int m=atoi(argv[2]);k=m/2;eps=m%2;n=(N-1)/2;canon=argc<4||atoi(argv[3]);if(N%2==0||n>128||k>n||k<1)return 2;
    for(int x=1;x<=n;x++){bits[x]=bit(x);full|=bits[x];for(int y=1;y<N;y++)if((x*y)%N==1){invs[x]=y;break;}}
    for(int x=1;x<=n;x++)for(int y=1;y<=n;y++){pairm[x][y]=bit(fold(x+y))|bit(fold(x-y));candm[x][y]=pairm[x][y];}
    a[0]=1;bool ok=dfs(1,1,eps?bits[1]:0,full^bits[1]);
    if(!ok){U nonunits=0;for(int x=1;x<=n;x++)if(gcd(x,N)>1)nonunits|=bits[x];canon=false;ok=dfs(0,0,0,nonunits);}
    cout<<"complete="<<(!ok)<<" found="<<ok<<" N="<<N<<" m="<<m<<" nodes="<<nodes<<" leaves="<<leaves<<" capacity_prunes="<<prunes<<"\n";
}
