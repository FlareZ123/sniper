#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <map>
#include <sstream>
#include <fstream>
#include <tuple>
#include <cstdint>
using namespace std;using U=__uint128_t;
constexpr int Q=127;constexpr U ALL=(U(1)<<127)-1;
U bit(int i){return U(1)<<i;}int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
U rot(U x,int d){if(!d)return x;return ((x<<d)&ALL)|(x>>(127-d));}
U canon(U x){U best=x,z=x;while(z){int i=first(z);z^=bit(i);best=min(best,rot(x,(127-i)%127));}return best;}
vector<int> points(U x){vector<int> a;while(x){int i=first(x);x^=bit(i);a.push_back(i);}return a;}
int mul(int x,int y){int r=0;while(y){if(y&1)r^=x;y>>=1;x<<=1;if(x&128)x^=131;}return r;}
array<int,Q> powers;vector<int> reps;array<vector<U>,128> kernels;
void initfield(){powers[0]=1;for(int i=1;i<Q;i++)powers[i]=mul(powers[i-1],2);set<int> ps(powers.begin(),powers.end());if(ps.size()!=127||mul(powers.back(),2)!=1)abort();
 for(int g=1;g<Q;g++){int m=g,v=g;for(int i=1;i<7;i++){v=v*2%Q;m=min(m,v);}if(g==m)reps.push_back(g);}if(reps.size()!=18)abort();
 set<U> us={bit(0)};for(int d=0;d<4;d++){set<U> next;for(U u:us)for(int v=1;v<128;v++)if(!(u&bit(v))){U t=u,z=u;while(z){int i=first(z);z^=bit(i);t|=bit(i^v);}next.insert(t);}us.swap(next);}if(us.size()!=11811)abort();for(U u:us)for(int x:points(u))kernels[x].push_back(u);
 for(int x=1;x<128;x++)if(kernels[x].size()!=1395)abort();
}
struct Model{array<int,Q> a;array<array<uint8_t,Q>,Q> f;array<int,Q> t;int g;
 Model(array<int,3>d,vector<int> J,int gg):g(gg){for(int h=0;h<Q;h++)a[h]=powers[g*h%Q];int C=0;for(int j:J)C^=a[j];if(!C)abort();array<int,Q> b; b.fill(C);for(int j:J)b[j]^=a[j];
 for(int k:d){array<int,Q> c{};int h=0,s=0;for(int j=1;j<Q;j++){int prev=h;h=(h+k)%Q;c[h]=c[prev]^b[h];s^=c[h];}if((c[0]^c[(Q-k)%Q])!=b[0])abort();for(int &x:c)x^=s;b=c;}
 for(int r=0;r<Q;r++){t[r]=mul(a[r],C);for(int h=0;h<Q;h++)f[r][h]=mul(a[r],b[(h-r+Q)%Q]);}
 for(int r=0;r<2;r++)for(int h=0;h<Q;h++){int v=0;bool cover=false;for(int j:J){v^=f[r][(h-j+Q)%Q];cover|=(h-j+Q)%Q==r;}if(v!=(t[r]^(cover?a[h]:0)))abort();}
 }
 bool check(U R,const vector<int>&J,U &kernel){array<int,Q> v{};int tt=0;for(int r:points(R)){tt^=t[r];for(int h=0;h<Q;h++)v[h]^=f[r][h];}
 U D=0;for(int h=0;h<Q;h++){int vals[8],i=0;for(int j:J){int x=(h-j+Q)%Q;vals[i++]=v[x]^((R&bit(x))?a[h]:0);}for(int i=0;i<8;i++)for(int j=0;j<i;j++){int x=vals[i]^vals[j];if(!x||x==tt)return false;D|=bit(x);}if(pc(D)>112)return false;}
 for(U u:kernels[tt])if(!(u&D)){kernel=u;return true;}return false;
 }
};

int tr(int x){int r=0;for(int k=0;k<7;k++){r^=x;x=mul(x,x);}if(r>1)abort();return r;}
vector<array<int,3>> cubes(){set<array<int,3>> st;for(int a=2;a<=63;a++)for(int b=a+1;b<=63;b++){
 array<int,3>d={1,a,b};set<int> J;for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=d[i];J.insert(s%Q);}if(J.size()!=8)continue;
 array<int,3> c=d;for(int k=0;k<3;k++){array<int,3> z;int t=1;while(t*d[k]%Q!=1)t++;for(int i=0;i<3;i++){int x=d[i]*t%Q;z[i]=min(x,Q-x);}sort(z.begin(),z.end());c=min(c,z);}st.insert(c);
 }return {st.begin(),st.end()};}
int pw(int x,int n){int r=1;while(n){if(n&1)r=mul(r,x);x=mul(x,x);n>>=1;}return r;}
struct ZF{U z;array<int,Q> f{};};
ZF calc(const Model &m, int r,int d){ZF z{};int t=0;for(int h=0;h<Q;h++){int x=m.a[h];if(tr((r?pw(x,(1<<r)+1):0)^mul(d,x))){z.z|=bit(h);t^=m.t[h];for(int i=0;i<Q;i++)z.f[i]^=m.f[h][i];}}if(t)abort();return z;}
long long tested=0,nonzero=0,zero=0,large=0;
bool check(const Model &m,const vector<int>&J,const ZF&z,U &kernel){U D=0;for(int h=0;h<Q;h++){int vals[8],i=0;for(int j:J){int x=(h-j+Q)%Q;vals[i++]=z.f[x]^((z.z&bit(x))?m.a[h]:0);}for(int i=0;i<8;i++)for(int j=0;j<i;j++){int x=vals[i]^vals[j];if(!x){++zero;return false;}D|=bit(x);}if(pc(D)>112){++large;return false;}}++nonzero;for(U u:kernels[0])if(!(u&D)){kernel=u;return true;}return false;}
int main(int argc,char**argv){initfield();auto cs=cubes();int lo=atoi(argv[1]),hi=atoi(argv[2]);for(int id=lo;id<hi;id++){auto ds=cs[id];vector<int> J;for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=ds[i];J.push_back(s%Q);}for(int g:reps){Model m(ds,J,g);vector<ZF> f;for(int i=0;i<7;i++)f.push_back(calc(m,0,1<<i));for(int r=1;r<=3;r++){ZF z=calc(m,r,0);for(int d=0;d<128;d++){if(d){int p=__builtin_ctz(d);z.z^=f[p].z;for(int h=0;h<Q;h++)z.f[h]^=f[p].f[h];}U kernel;++tested;if(check(m,J,z,kernel)){cout<<"FOUND "<<id<<" g "<<g<<" r "<<r<<" d "<<(d^(d>>1))<<" U";for(int x:points(kernel))cout<<" "<<x;cout<<"\n";return 0;}}}}
if(id%10==0)cout<<"PROGRESS "<<id<<" tested="<<tested<<" nonzero="<<nonzero<<"\n"<<flush;
}cout<<"END tested="<<tested<<" nonzero="<<nonzero<<" zero="<<zero<<" large="<<large<<"\n";
}
