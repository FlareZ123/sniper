#define N12_GLOBAL_LIBRARY
#include "n12_global83.cpp"
#undef N12_GLOBAL_LIBRARY
// For canonical (D,T_U), enumerate every rank-three four-space in T_U^perp.
using K12=array<M,4>;
array<M,8> basis8;M dualword[256];bool rank3[256];
vector<K12> ext;
void exgen(int d,int prev,array<int,16>&t){if(d==4){array<M,16>s{};for(int i=1;i<16;i++)s[i]=dualword[t[i]];ext.push_back(reduce4(s));return;}for(int p=prev+1;p<=4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));bool pass=true;for(int i=0;i<(1<<d);i++){int z=t[i]^v;t[i+(1<<d)]=z;if(!rank3[z]){pass=false;break;}}if(pass)exgen(d+1,p,t);}}}
M xtranspose(array<int,3> g){M z=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)z|=((g[i]>>j)&1)<<(4*j+i);return z;}
array<int,3> xinvt(array<int,3> g){int a[3]{};for(int i=0;i<3;i++)for(int p=1;p<8;p++)if(((p&1?g[0]:0)^(p&2?g[1]:0)^(p&4?g[2]:0))==(1<<i))a[i]=p;M t=xtranspose({a[0],a[1],a[2]});return {t&15,(t>>4)&15,(t>>8)&15};}
int main(){for(int m=0;m<65536;m++){int im0=0;for(int p=0;p<16;p++)im0|=1<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im0));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=1;p<16;p++)if(act(m,p)==(1<<i))dinv[m]|=p<<(4*i);}}for(M L:GL)if(mm(L,D0)==mm(D0,L))central.push_back(L);assert(central.size()==12);for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(a!=b)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b))XGL.push_back({a,b,c});assert(XGL.size()==168);
 T4 T{18,72,1546,2824};auto ts=spanT(T);assert(reduce4(ts)==T);vector<M> W{0};bool seen[4096]{};seen[0]=1;for(int m=1;m<4096;m++){if(seen[m])continue;bool ok=true;for(M t:T)if(dot(m,t))ok=false;if(!ok)continue;int n=W.size();basis8[__builtin_ctz((unsigned)n)]=m;for(int i=0;i<n;i++){M z=W[i]^m;W.push_back(z);seen[z]=1;}}assert(W.size()==256);int count=0;for(int i=1;i<256;i++){dualword[i]=W[i];rank3[i]=__builtin_popcount(im(W[i]))==8;count+=rank3[i];}cout<<"perp rank-three words "<<count<<"\n";
 array<int,16> t{};exgen(0,-1,t);set<K12> all(ext.begin(),ext.end());assert(all.size()==ext.size());cout<<"extensions "<<ext.size()<<"\n";
 vector<pair<M,array<int,3>>> stab;for(M L:central)for(auto g:XGL){array<M,16>s{};for(int i=1;i<16;i++)s[i]=mm(L,xact(ts[i],g));if(reduce4(s)==T)stab.emplace_back(tr(dinv[L]),xinvt(g));}cout<<"pair stabilizer "<<stab.size()<<"\n";
 int orbs=0;while(!all.empty()){auto b=*all.begin();auto s=spanT(b);set<K12> o;for(auto [L,g]:stab){array<M,16>v{};for(int i=1;i<16;i++)v[i]=mm(L,xact(s[i],g));auto b0=reduce4(v);for(M z:b0)for(M w:T)assert(!dot(z,w));o.insert(b0);}for(auto x:o)assert(all.erase(x)==1);cout<<"ORBIT "<<orbs++<<" size "<<o.size()<<" dual basis";for(M x:b)cout<<" "<<x;cout<<"\n";}cout<<"total orbits "<<orbs<<"\n";
}
