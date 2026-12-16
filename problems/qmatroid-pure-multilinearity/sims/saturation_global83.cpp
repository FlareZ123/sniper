#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
using Mask=unsigned;
int act(int A,int h){int z=0;for(int i=0;i<4;i++)if(h>>i&1)z^=(A>>(4*i))&15;return z;}
int dot(int a,int b){return __builtin_parity(a&b);}
Mask plane(int h,int k){return 1u|(1u<<h)|(1u<<k)|(1u<<(h^k));}
Mask ann(Mask E){Mask z=0;for(int l=1;l<16;l++){bool good=true;for(int h=1;h<16;h++)if((E>>h&1)&&dot(l,h))good=false;if(good)z|=1u<<l;}return z;}
array<int,8> eval(int A){array<int,8> t{};for(int h=1;h<8;h++)t[h]=act(A,h);return t;}
int main(){for(int D:{14402,38978,63554,22594,51250}){long long count=0, allLine=0,allCarrier=0;map<int,long long> hist,hh;int witnesses=0;
 for(int eta=1;eta<16;eta++){array<int,8> w{};int n=1;for(int h=1;h<16;h++)if(!dot(eta,h)&&find(w.begin(),w.begin()+n,h)==w.begin()+n){for(int i=0;i<n;i++)w[n+i]=w[i]^h;n*=2;}assert(n==8);array<Mask,8> E{};for(int i=1;i<8;i++){E[i]=plane(w[i],act(D,w[i]));assert(__builtin_popcount(E[i])==4);}
 vector<array<int,8>> good;for(int A=0;A<4096;A++){auto v=eval(A);bool ok=true;for(int i=1;i<8;i++)if(E[i]>>v[i]&1){ok=false;break;}if(ok)good.push_back(v);}
 map<Mask,int> carr;for(int h=1;h<16;h++)if(dot(eta,h)){Mask p=plane(h,act(D,h));bool contains=false;for(int i=1;i<8;i++)if(E[i]==p)contains=true;if(!contains){Mask a=ann(p);assert(!carr.count(a));carr[a]=h;}}
 long long local=0,lc=0;for(auto &L:good)for(auto &M:good){bool ok=true;for(int i=1;i<8;i++)if(E[i]>>(L[i]^M[i])&1){ok=false;break;}if(!ok)continue;count++;local++;
 // Three images K(w_i) determine each row evaluation. p_lambda unique.
 array<Mask,4> lambda{};int used=0;for(int l=1;l<16;l++){int p0=0;for(int p=1;p<16;p++){bool z=true;for(int i:{1,2,4}){int h=((p&1)?w[i]:0)^((p&2)?act(D,w[i]):0)^((p&4)?L[i]:0)^((p&8)?M[i]:0);if(dot(l,h)){z=false;break;}}if(z){assert(!p0);p0=p;}}assert(p0&&!(used>>p0&1));used|=1<<p0;lambda[p0>>2]|=1u<<l;}assert(used==65534);assert(__builtin_popcount(lambda[0])==3);for(int j=1;j<4;j++)assert(__builtin_popcount(lambda[j])==4);
 int lines=0,carriers=0;array<int,4> hs{};for(int v=1;v<4;v++){Mask m=lambda[v];bool line=false;for(int a=1;a<16;a++)if(m>>a&1)for(int b=a+1;b<16;b++)if(m>>b&1&&b<(a^b)&&(m>>(a^b)&1)){assert(!line);line=true;Mask z=(1u<<a)|(1u<<b)|(1u<<(a^b));if(carr.count(z)){carriers++;hs[v]=carr[z];}}lines+=line;}hist[lines]++;hh[carriers]++;if(lines==3)allLine++;if(carriers==3){allCarrier++;lc++;if(witnesses<3){cout<<"WITNESS "<<D<<" eta "<<eta<<" W "<<w[1]<<" "<<w[2]<<" "<<w[4]<<" L "<<L[1]<<" "<<L[2]<<" "<<L[4]<<" M "<<M[1]<<" "<<M[2]<<" "<<M[4]<<" h "<<hs[1]<<" "<<hs[2]<<" "<<hs[3]<<"\n";witnesses++;}}}
 cout<<"local "<<D<<" "<<eta<<" "<<good.size()<<" "<<carr.size()<<" "<<local<<" "<<lc<<"\n";}
 cout<<"TOTAL "<<D<<" "<<count<<" "<<allLine<<" "<<allCarrier<<" lines";for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;cout<<" carriers";for(auto [k,v]:hh)cout<<" "<<k<<":"<<v;cout<<"\n";cout.flush();}}
