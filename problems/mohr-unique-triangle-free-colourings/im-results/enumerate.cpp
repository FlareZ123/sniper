#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
using P=array<int,4>;
vector<P> perms;
int canonAB(int m){
 int best=65536;
 for(auto p:perms){P a{}; for(int i=0;i<4;i++)for(int j=0;j<4;j++) if(m>>(4*i+p[j])&1)a[i]|=1<<j;
 sort(a.begin(),a.end()); int q=0; for(int i=0;i<4;i++)q|=a[i]<<(4*i);best=min(best,q);}
 return best;
}
bool connected(int m){
 int a=1,b=0;for(int t=0;t<8;t++){for(int i=0;i<4;i++)if(a>>i&1)b|=(m>>(4*i))&15;
 for(int i=0;i<4;i++)if(((m>>(4*i))&15)&b)a|=1<<i;}
 return a==15&&b==15;
}
array<array<bool,12>,12> adj(int m,array<int,4> ns){array<array<bool,12>,12> g{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(m>>(4*i+j)&1)g[i][4+j]=g[4+j][i]=1;for(int i=0;i<4;i++)for(int j=0;j<8;j++)if(ns[i]>>j&1)g[8+i][j]=g[j][8+i]=1;return g;}
U canon(int m,array<int,4> ns){auto g=adj(m,ns);U best=(1ULL<<48)-1;array<int,3> c{0,1,2};do{for(auto p:perms)for(auto q:perms)for(auto r:perms){array<P,3> ps{p,q,r};U z=0;int t=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)for(int a:ps[i])for(int b:ps[j]){z|=U(g[4*c[i]+a][4*c[j]+b])<<t++;}best=min(best,z);}}while(next_permutation(c.begin(),c.end()));return best;}
int main(){P p{0,1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 set<U> results;unsigned long long bases=0,connected_masks=0,cases=0,covered=0,unique=0;
 for(int m=0;m<65536;m++){
 if(!connected(m))continue;
 connected_masks++;
 if(canonAB(m)!=m)continue;
 bases++;
 vector<array<int,8>> color;
 for(int c=0;c<6561;c++){int v=c,hi=-1;array<int,8> a;bool ok=1;for(int i=0;i<8;i++){a[i]=v%3;v/=3;if(a[i]>hi+1){ok=0;break;}hi=max(hi,a[i]);}if(!ok)continue;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if((m>>(4*i+j)&1)&&a[i]==a[4+j])ok=0;if(!ok)continue;
 if(a==array<int,8>{0,0,0,0,1,1,1,1})continue;
 color.push_back(a);}
 int words=(color.size()+63)/64;vector<int> types;vector<vector<U>> masks;
 for(int n=1;n<256;n++){if(!(n&15)||!(n&240))continue;bool ok=1;for(int i=0;i<4;i++)if((n>>i&1)&&((m>>(4*i))&(n>>4)&15))ok=0;if(!ok)continue;
 types.push_back(n);vector<U> bits(words,0);for(int j=0;j<(int)color.size();j++){int used=0;for(int i=0;i<8;i++)if(n>>i&1)used|=1<<color[j][i];if(used!=7)bits[j/64]|=1ULL<<(j%64);}masks.push_back(bits);}
 int t=types.size();
 for(int a=0;a<t;a++)for(int b=a;b<t;b++)for(int c=b;c<t;c++)for(int d=c;d<t;d++){
 cases++;if((types[a]|types[b]|types[c]|types[d])!=255)continue;covered++;bool ok=1;for(int w=0;w<words;w++)if(masks[a][w]&masks[b][w]&masks[c][w]&masks[d][w]){ok=0;break;}if(!ok)continue;
 unique++;U z=canon(m,{types[a],types[b],types[c],types[d]});if(results.insert(z).second){cout<<"class "<<z<<" edges "<<__builtin_popcountll(z)<<" base "<<m<<" neighborhoods "<<types[a]<<","<<types[b]<<","<<types[c]<<","<<types[d]<<endl;}}
 }
 cout<<"connected masks "<<connected_masks<<" bases "<<bases<<" multisets "<<cases<<" covered "<<covered<<" unique labeled representatives "<<unique<<" classes "<<results.size()<<endl;
 for(auto z:results)cout<<z<<endl;
}
