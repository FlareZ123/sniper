#include <bits/stdc++.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
const u32 I=1|(2<<5)|(4<<10)|(8<<15)|(16<<20);
int av(u32 a,int x){int v=0;while(x){int j=__builtin_ctz(x);x&=x-1;v^=(a>>(5*j))&31;}return v;}
u32 prod(u32 a,u32 b){u32 t=0;for(int j=0;j<5;j++)t|=av(a,(b>>(5*j))&31)<<(5*j);return t;}
bool inv(u32 a){u32 s=1;for(int j=0;j<5;j++){int c=a>>(5*j)&31;if(s>>c&1)return false;u32 t=s;while(t){int x=__builtin_ctz(t);t&=t-1;s|=1u<<(x^c);}}return true;}
u32 inverse(u32 a){u32 ans=0;for(int x=1;x<32;x++){int y=av(a,x);if(__builtin_popcount(y)==1)ans|=x<<(5*__builtin_ctz(y));}return ans;}
struct Plane{u32 mask;array<uint8_t,32> q;};vector<Plane> planes;
vector<pair<u32,u32>> centra;map<int,vector<pair<u32,u32>>> centralizers;set<pair<int,u32>> allreps;vector<pair<int,u32>> allAs;u32 A;int typ;
u64 raw=0,orbits=0;map<int,u64> hist;
int classify(u32 B, vector<u32>* goodout=nullptr){int good=0;int aa[5],bb[5];for(int j=0;j<5;j++){aa[j]=(A>>(5*j))&31;bb[j]=(B>>(5*j))&31;}
 for(auto& E:planes){int basis[9]={};int used=0;for(int j=0;j<5;j++){int t=E.q[1<<j]|(E.q[aa[j]]<<3)|(E.q[bb[j]]<<6);while(t){int k=31-__builtin_clz(t);if(basis[k])t^=basis[k];else{basis[k]=t;used|=1<<k;break;}}assert(t);}
  int free=(~used)&511;uint8_t s[9]={};int comp[3][8]={};for(int j=0;j<9;j++){int t=1<<j;for(int k=8;k>=0;k--)if(basis[k]&&(t>>k&1))t^=basis[k];int c=0,fr=free,k=0;while(fr){int i=__builtin_ctz(fr);fr&=fr-1;c|=((t>>i)&1)<<k++;}s[j]=c;}
  for(int j=0;j<3;j++)for(int x=1;x<8;x++)comp[j][x]=comp[j][x&(x-1)]^s[3*j+__builtin_ctz(x)];unsigned m=1;for(int x=1;x<8&&m!=65535;x++){int a=comp[0][x],b=comp[1][x],c=comp[2][x];m|=(1u<<a)|(1u<<b)|(1u<<c)|(1u<<(a^b))|(1u<<(a^c))|(1u<<(b^c))|(1u<<(a^b^c));}if(m!=65535){assert(__builtin_popcount(m)==15);good++;if(goodout)goodout->push_back(E.mask);}
 }
 return good;
}
void handle(u32 B){raw++;u32 mn=min({B,B^I,B^A,B^A^I});if(B!=mn)return;
 for(auto [P,Q]:centra){u32 b=prod(prod(P,B),Q);if(min({b,b^I,b^A,b^A^I})<B)return;}
 orbits++;allreps.insert({typ,B});vector<u32> good;int g=classify(B,&good);hist[g]++;assert(g<=8);
 vector<u32> carriers;
 for(int v=1;v<32;v++){int a=av(A,v),b=av(B,v);u32 m=0;for(int y=0;y<8;y++){int w=(y&1?v:0)^(y&2?a:0)^(y&4?b:0);m|=1u<<w;}assert(__builtin_popcount(m)==8);carriers.push_back(m);}
 for(auto E:good){int n=0;for(auto M:carriers)n+=((M&E)==E);assert(n<=1);}
 for(int i=0;i<g;i++)for(int j=0;j<i;j++)if((good[i]&good[j])!=1)
    for(auto M:carriers)assert((M&(good[i]|good[j]))!=(good[i]|good[j]));
}
void rec(int j,u32 B,array<u32,4> sp){if(j==5){handle(B);return;}int a=(A>>(5*j))&31;int ii=1<<j;for(int v=0;v<32;v++){int w[4]={v,v^ii,v^a,v^a^ii};if((sp[0]>>w[0]&1)||(sp[1]>>w[1]&1)||(sp[2]>>w[2]&1)||(sp[3]>>w[3]&1))continue;array<u32,4> ns=sp;for(int k=0;k<4;k++){u32 t=sp[k];while(t){int x=__builtin_ctz(t);t&=t-1;ns[k]|=1u<<(x^w[k]);}}rec(j+1,B|((u32)v<<(5*j)),ns);}}
int poly_mod(int a,int b){int db=31-__builtin_clz(b);while(a&&(31-__builtin_clz(a))>=db)a^=b<<((31-__builtin_clz(a))-db);return a;}
bool irreducible(int f,int n){for(int d=1;2*d<=n;d++)for(int p=1<<d;p<1<<(d+1);p++)if(poly_mod(f,p)==0)return false;return true;}
u32 companion(int f,int n,int off){u32 a=0;for(int j=0;j<n-1;j++)a|=(1u<<(off+j+1))<<(5*(off+j));a|=((f^(1<<n))<<off)<<(5*(off+n-1));return a;}
u32 evalpoly(u32 a,int f){u32 p=I,x=0;for(int i=0;i<=5;i++){if(f>>i&1)x^=p;p=prod(a,p);}return x;}
u32 canonB(int tag,u32 a,u32 b){u32 z=UINT32_MAX;for(auto [P,Q]:centralizers[tag]){u32 c=prod(prod(P,b),Q);z=min({z,c,c^I,c^a,c^a^I});}return z;}
pair<int,u32> canon(u32 a,u32 b){int tag=-1;u32 P=0,A0=0;
 for(auto [t,c]:allAs){int f=t<100?t:0;if(t>=100){int g=t-100;for(int i=0;i<=2;i++)if(7>>i&1)f^=g<<i;}if(evalpoly(a,f)==0){assert(tag<0);tag=t;A0=c;}}
 assert(tag>0);
 if(tag<100){for(int v=1;v<32;v++){u32 p=0;int x=v;for(int i=0;i<5;i++){p|=x<<(5*i);x=av(a,x);}if(inv(p)){P=p;break;}}}
 else{u32 f2=evalpoly(a,7),f3=evalpoly(a,tag-100);int v=0,w=0;for(int x=1;x<32;x++){if(!av(f2,x)&&!v)v=x;if(!av(f3,x)&&!w)w=x;}assert(v&&w);int z=w;P=v|(av(a,v)<<5);for(int i=0;i<3;i++){P|=z<<(10+5*i);z=av(a,z);}}
 assert(inv(P));auto Q=inverse(P);assert(prod(prod(Q,a),P)==A0);return {tag,canonB(tag,A0,prod(prod(Q,b),P))};
}
void quotient_marking(){set<pair<int,u32>> unseen=allreps;map<int,int> sizehist,goodhist,disjh;vector<pair<int,u32>> reps;while(!unseen.empty()){
 auto [tag,b]=*unseen.begin();A=0;for(auto [t,a]:allAs)if(t==tag)A=a;assert(A);u32 a=A;u32 op[8]={0,I,a,I^a,b,I^b,a^b,I^a^b};set<pair<int,u32>> orbit;
 for(int i=1;i<8;i++){auto in=inverse(op[i]);for(int j=1;j<8;j++)if(i!=j){int k=1;while(k==i||k==j||k==(i^j))k++;orbit.insert(canon(prod(op[j],in),prod(op[k],in)));}}
 assert(orbit.count({tag,b}));for(auto p:orbit){assert(unseen.erase(p)==1);}sizehist[orbit.size()]++;vector<u32> E;int g=classify(b,&E);goodhist[g]++;int disj=0;for(int mask=0;mask<(1<<g);mask++){bool ok=1;for(int i=0;i<g;i++)if(mask>>i&1)for(int j=0;j<i;j++)if(mask>>j&1)ok&=(E[i]&E[j])==1;if(ok)disj=max(disj,__builtin_popcount((unsigned)mask));}disjh[disj]++;reps.push_back({tag,b});cout<<tag<<" "<<a<<" "<<b<<" "<<orbit.size()<<" "<<g<<" "<<disj;for(auto e:E)cout<<" "<<e;cout<<"\n";
 }cerr<<"full pencil types "<<reps.size()<<" orbit sizes";for(auto [g,n]:sizehist)cerr<<" "<<g<<":"<<n;cerr<<" good";for(auto [g,n]:goodhist)cerr<<" "<<g<<":"<<n;cerr<<" disjoint";for(auto [g,n]:disjh)cerr<<" "<<g<<":"<<n;cerr<<"\n";
 assert(reps.size()==390);assert((sizehist==map<int,int>{{2,1},{6,1},{14,17},{42,371}}));assert((disjh==map<int,int>{{0,95},{1,151},{2,108},{3,26},{4,3},{5,4},{6,1},{8,2}}));
}
int main(){set<u32> E;for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)E.insert(1u|(1u<<a)|(1u<<b)|(1u<<(a^b)));for(auto m:E){Plane e;e.mask=m;vector<int> basis;u32 s=m;for(int i=1;i<32&&basis.size()<3;i++)if(!(s>>i&1)){basis.push_back(i);u32 t=s;while(t){int x=__builtin_ctz(t);t&=t-1;s|=1u<<(x^i);}}for(int x=0;x<8;x++){int v=0;for(int j=0;j<3;j++)if(x>>j&1)v^=basis[j];u32 t=m;while(t){int w=__builtin_ctz(t);t&=t-1;e.q[v^w]=x;}}planes.push_back(e);}assert(planes.size()==155);vector<pair<int,u32>> As;for(int f=32;f<64;f++)if(irreducible(f,5))As.push_back({f,companion(f,5,0)});for(int f=8;f<16;f++)if(irreducible(f,3))As.push_back({100+f,companion(7,2,0)|companion(f,3,2)});assert(As.size()==8);allAs=As;u64 nt=0;for(auto [tag,a]:As){A=a;typ=tag;centra.clear();raw=orbits=0;hist.clear();u32 p[5]={I};for(int i=1;i<5;i++)p[i]=prod(A,p[i-1]);for(int x=1;x<32;x++){u32 c=0;for(int i=0;i<5;i++)if(x>>i&1)c^=p[i];if(inv(c))centra.push_back({c,inverse(c)});}assert(centra.size()==(tag<100?31:21));centralizers[tag]=centra;rec(0,0,{1,1,1,1});cerr<<"type "<<tag<<" A "<<A<<" raw "<<raw<<" orbits "<<orbits<<" hist";for(auto [g,n]:hist)cerr<<" "<<g<<":"<<n;cerr<<"\n";assert(raw==(tag<100?219136:217728));assert(orbits==(tag<100?1774:2592));nt+=raw;}assert(nt==1750272&&allreps.size()==15828);quotient_marking();}
