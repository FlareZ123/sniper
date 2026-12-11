#include <bits/stdc++.h>
using namespace std; using M=uint16_t; using R=array<M,7>;
const M I=0x8421; int rk[65536]; M inv[65536]; vector<M> gl;
int ev(M a,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=(a>>(4*i))&15;return z;}
M mm(M a,M b){M z=0;for(int i=0;i<4;i++)z|=ev(a,(b>>(4*i))&15)<<(4*i);return z;}
M tr(M a){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)z|=1<<(4*j+i);return z;}
int dot(M a,M b){return __builtin_parity(unsigned(a&b));}
vector<M> span(vector<M> b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}sort(s.begin(),s.end());return s;}
R rspan(M a,M b,M c){R r{a,b,c,M(a^b),M(a^c),M(b^c),M(a^b^c)};sort(r.begin(),r.end());return r;}
int main(int argc,char**argv){int type=argc>1?atoi(argv[1]):0;assert(type>=0&&type<2);for(int a=0;a<65536;a++){int mask=0;for(int p=0;p<16;p++)mask|=1<<ev(a,p);rk[a]=__builtin_ctz(__builtin_popcount(unsigned(mask)));if(rk[a]==4){gl.push_back(a);for(int i=0;i<4;i++)for(int x=0;x<16;x++)if(ev(a,x)==1<<i)inv[a]|=x<<(4*i);assert(mm(a,inv[a])==I);}}
 vector<M> basis={I,4698,9135,M(type?19607:19475)};auto B=span(basis);for(M a:B)assert(a==0||rk[a]==4);vector<M>D;bool good[65536]{};for(M a:gl){bool ok=true;for(M b:basis)if(dot(a,b))ok=false;if(ok){D.push_back(a);good[a]=true;}}assert(D.size()==1320);set<R> all;
 for(M a:D)for(M b:D){if(b<=a||b>(a^b)||!good[a^b])continue;for(M c:D){if(c<=b||c>(c^a)||c>(c^b)||c>(c^a^b))continue;if(!good[c^a]||!good[c^b]||!good[c^a^b])continue;all.insert(rspan(a,b,c));}}
 cerr<<"type "<<type<<" R total "<<all.size()<<"\n";vector<pair<M,M>> group;
 for(M a:B)if(a)for(M g:gl){M h=mm(inv[a],inv[g]);bool ok=true;for(M b:basis)if(!binary_search(B.begin(),B.end(),mm(mm(g,b),h))){ok=false;break;}if(ok)group.push_back({tr(inv[g]),tr(inv[h])});}
 cerr<<"group "<<group.size()<<"\n";int n=0,total=0;while(!all.empty()){R r=*all.begin();int erased=0,stabilizer=0;for(auto [A,B]:group){R q;for(int i=0;i<7;i++)q[i]=mm(mm(A,r[i]),B);sort(q.begin(),q.end());for(M z:q)assert(good[z]);if(q==r)stabilizer++;erased+=all.erase(q);}assert(size_t(erased*stabilizer)==group.size());cout<<n++<<" "<<erased<<" "<<stabilizer;for(M x:r)cout<<" "<<x;cout<<"\n";total+=erased;}cerr<<"orbits "<<n<<" total "<<total<<"\n";}
