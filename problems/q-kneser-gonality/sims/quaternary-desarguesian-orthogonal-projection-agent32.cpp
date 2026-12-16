#include <bits/stdc++.h>
using namespace std;
using U=uint16_t;
const int Q=1024,q=4,n=5;
U mul[Q][Q],fr[Q],tr[Q],f4[4],field[Q],coord[Q],sc[4][Q],ev[Q][Q];
int mf2(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&Q)a^=Q|9;}return r;}
void setup(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=mf2(a,b);for(int a=1;a<Q;a++){bool ok=0;for(int b=1;b<Q;b++)if(mul[a][b]==1){ok=1;break;}assert(ok);}int w=0;for(int a=2;a<Q;a++)if(mul[a][a]==(a^1)){w=a;break;}assert(w);f4[0]=0;f4[1]=1;f4[2]=w;f4[3]=w^1;
 int powt[5]={1,2,4,8,16};for(int c=0;c<Q;c++){int a=0;for(int i=0;i<n;i++)a^=mul[f4[(c>>(2*i))&3]][powt[i]];field[c]=a;coord[a]=c;}for(int c=0;c<Q;c++)assert(coord[field[c]]==c);
 for(int a=0;a<Q;a++){fr[a]=mul[mul[a][a]][mul[a][a]];for(int s=0;s<4;s++)sc[s][a]=mul[f4[s]][a];}
 for(int a=0;a<Q;a++){int x=a,t=0;for(int i=0;i<n;i++){t^=x;x=fr[x];}assert(x==a&&fr[t]==t);tr[a]=t;}
 cout<<"field w "<<w<<endl;
}
vector<vector<U>> spaces(int d){vector<vector<U>> out;vector<int> piv(d);
 function<void(int,int)> rec=[&](int i,int from){if(i==d){vector<pair<int,int>> free;for(int a=0;a<d;a++)for(int b=piv[a]+1;b<n;b++)if(find(piv.begin(),piv.end(),b)==piv.end())free.push_back({a,b});for(int z=0;z<(1<<(2*free.size()));z++){vector<U> r(d);for(int a=0;a<d;a++)r[a]=1<<(2*piv[a]);for(int j=0;j<(int)free.size();j++)r[free[j].first]|=((z>>(2*j))&3)<<(2*free[j].second);for(auto& x:r)x=field[x];out.push_back(r);}return;}for(int j=from;j<=n-d+i;j++){piv[i]=j;rec(i+1,j+1);}};rec(0,0);return out;}
struct Space3{array<U,3>b;array<U,64> vec;array<U,16> reps;array<uint8_t,Q> mask;};
vector<Space3> us;
vector<vector<U>> wspaces;
void subspaces(){wspaces=spaces(2);auto v=spaces(3);assert(wspaces.size()==5797&&v.size()==5797);for(auto b:v){Space3 u;u.mask.fill(0);copy(b.begin(),b.end(),u.b.begin());for(int j=0;j<64;j++){int x=sc[j&3][b[0]]^sc[(j>>2)&3][b[1]]^sc[j>>4][b[2]];u.vec[j]=x;u.mask[x]=1;}array<uint8_t,Q> seen{};int i=0;for(int x=0;x<Q;x++)if(!seen[x]){assert(i<16);u.reps[i++]=x;for(int y:u.vec)seen[x^y]=1;}assert(i==16);us.push_back(move(u));}cout<<"spaces "<<wspaces.size()<<" "<<us.size()<<endl;}
void spread(int eta,int zeta,bool inverse){for(int a=0;a<Q;a++)for(int x=0;x<Q;x++){
 int y=mul[x][mul[a][a]]^mul[eta][mul[a][tr[mul[x][a]]]]^mul[a][tr[mul[x][zeta]]]^mul[zeta][tr[mul[x][a]]];
 if(inverse&&a)ev[a][y]=x;else ev[a][x]=y;
 }for(int x=1;x<Q;x++){array<uint8_t,Q>seen{};for(int a=0;a<Q;a++){int y=ev[a][x];assert(!seen[y]);seen[y]=1;}}
 for(int a=0;a<Q;a++)for(int x=0;x<Q;x+=11)for(int s=0;s<4;s++)assert(ev[a][sc[s][x]]==sc[s][ev[a][x]]);
}
void projected(int r){for(int s=0;s<Q;s++)for(int x=0;x<Q;x++){
 int c=tr[x],w=x^c;int b=tr[mul[w][s]],y=mul[w][mul[s][s]]^mul[s][c^b];
 int tau=tr[y]^mul[r][b];
 w^=tau;c^=mul[r][tau];b=tr[mul[w][s]];y=mul[w][mul[s][s]]^mul[s][c^b];
 y^=tau;assert(tr[y]==mul[r][b]);ev[s][x]=y^mul[r^1][b];
 }for(int x=1;x<Q;x++){array<uint8_t,Q> seen{};for(int a=0;a<Q;a++){int y=ev[a][x];assert(!seen[y]);seen[y]=1;}}
 for(int a=0;a<Q;a++)for(int x=0;x<Q;x+=11)for(int s=0;s<4;s++)assert(ev[a][sc[s][x]]==sc[s][ev[a][x]]);
}
int main(int argc,char**argv){setup();subspaces();int e=argc>1?atoi(argv[1]):2,z=argc>2?atoi(argv[2]):0,inv=argc>3?atoi(argv[3]):0;int eta=f4[e];if(inv==2)projected(f4[z]);else spread(eta,z,inv);uint64_t tests=0,passed1=0,passed2=0,sol=0;for(int i=0;i<(int)wspaces.size();i++){auto w=wspaces[i];array<U,Q>f;for(int a=0;a<Q;a++)f[ev[a][w[0]]]=ev[a][w[1]];
 for(int j=0;j<(int)us.size();j++){auto &u=us[j];int u0=u.b[0],u1=u.b[1],u2=u.b[2];for(int t:u.reps){tests++;int s=f[t];if(!u.mask[s^f[t^u0]])continue;passed1++;if(!u.mask[s^f[t^u1]]||!u.mask[s^f[t^u2]])continue;passed2++;bool ok=true;for(int x:u.vec)if(!u.mask[s^f[t^x]]){ok=false;break;}if(ok){sol++;cout<<"FOUND "<<i<<" "<<j<<" "<<t<<" "<<s<<" W "<<w[0]<<" "<<w[1]<<" U "<<u.b[0]<<" "<<u.b[1]<<" "<<u.b[2]<<endl;return 0;}}}
 if(i%1000==999)cerr<<"progress "<<i+1<<" passed "<<passed1<<" "<<passed2<<endl;
 }cout<<"NO SOLUTION eta "<<e<<" zeta "<<z<<" inverse "<<inv<<" tests "<<tests<<" pass1 "<<passed1<<" pass3 "<<passed2<<endl;
}
