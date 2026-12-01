#include <bits/stdc++.h>
using namespace std;
using U=uint32_t;
int mul[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}};
int inv[4]={0,1,3,2};
int sc[4][64];
int det2(int a){return mul[a&3][a>>4]^mul[(a>>2)&3][(a>>2)&3];}
int mv(int a,int v){return (mul[a&3][v&3]^mul[(a>>2)&3][v>>2]) | ((mul[(a>>2)&3][v&3]^mul[a>>4][v>>2])<<2);}
int dot(int a,int b){return mul[a&3][b&3]^mul[a>>2][b>>2];}
int detg(int a){return mul[a&3][a>>6]^mul[(a>>2)&3][(a>>4)&3];}
int app(int p,int a){return sc[a&3][p&63]^sc[(a>>2)&3][(p>>6)&63]^sc[a>>4][p>>12];}
int comp(int p,int r){return app(p,r&63)|(app(p,(r>>6)&63)<<6)|(app(p,r>>12)<<12);}
int normalize(int a){for(int i=0;i<3;i++)if((a>>(2*i))&3)return sc[inv[(a>>(2*i))&3]][a];return 0;}
vector<int> directions,conic;
vector<int> gl2,cong;
int conj(int g,int a){int r=g&15,s=g>>4;return dot(r,mv(a,r))|(dot(r,mv(a,s))<<2)|(dot(s,mv(a,s))<<4);}
struct Core {int p,u,v,b;};
vector<int> ulist;
int applyU(int u,int a){return (sc[(a&3)^(a>>4)][u&15]^sc[(a>>2)&3][u>>4]);}
int applyb(int b,int a){return mul[b&3][a&3]^mul[(b>>2)&3][(a>>2)&3]^mul[b>>4][a>>4];}
int inverse2(int a,int x){int t=det2(a);assert(t);int adj=(a>>4)|(a&12)|((a&3)<<4);return sc[inv[t]][mv(adj,x)];}
void setup(){for(int s=0;s<4;s++)for(int x=0;x<64;x++)for(int i=0;i<3;i++)sc[s][x]|=mul[s][(x>>(2*i))&3]<<(2*i);
 for(int x=1;x<64;x++)if(normalize(x)==x){directions.push_back(x);if(!det2(x))conic.push_back(x);}assert(directions.size()==21&&conic.size()==5);
 for(int g=0;g<256;g++)if(detg(g)){gl2.push_back(g);cong.push_back(conj(g,1)|(conj(g,4)<<6)|(conj(g,16)<<12));}assert(gl2.size()==180);
 for(int u=0;u<256;u++){bool ok=1;for(int a:conic){int k=1;while(mv(a,k))k++;if(!dot(applyU(u,a),k)){ok=0;break;}}if(ok)ulist.push_back(u);}cout<<"u list "<<ulist.size()<<endl;
}
vector<int> porbits(){vector<bool> alive(1<<18);int cnt=0;for(int p=0;p<(1<<18);p++){bool ok=1;for(int a:directions)if(!app(p,a)){ok=0;break;}if(!ok)continue;for(int a:conic)if(!det2(app(p,a))){ok=0;break;}if(ok){alive[p]=1;cnt++;}}cout<<"eligible p "<<cnt<<endl;vector<int> reps;for(int p=0;p<(1<<18);p++)if(alive[p]){reps.push_back(p);set<int> orb;for(int g:cong){int z=comp(p,g);for(int h:cong)orb.insert(comp(h,z));}int n=0;for(int z:orb){if(alive[z])n++;alive[z]=0;}assert(n==int(orb.size()));cout<<"p "<<p<<" orbit "<<orb.size()<<" alive "<<n<<endl;}return reps;}
vector<Core> cores(int p){vector<Core> res;vector<int> both;for(int a:directions)if(det2(a)&&det2(app(p,a)))both.push_back(a);assert(both.size()==11);for(int u:ulist)for(int v:ulist){vector<int> ban;for(int a:both){int c=app(p,a),x=applyU(u,a),y=applyU(v,c);ban.push_back(dot(x,inverse2(a,x))^dot(y,inverse2(c,y)));}for(int b=0;b<64;b++){bool ok=1;for(int j=0;j<11;j++)if(applyb(b,both[j])==ban[j]){ok=0;break;}if(ok)res.push_back({p,u,v,b});}}return res;}
using Bits=array<uint64_t,4>;
struct Constraint{uint8_t a,w,z;};
struct BC {int B,C;vector<Constraint> eq;};
Bits masks[16][16][4];
int dot4[16][16],mvg[256][16],mtg[256][16],mvs[64][16];
int rhsC[16][16][4],rhsA[16][16][4];
vector<int> pairdir;
vector<int> projB;
int scaleg(int s,int B){return sc[s][B&15]|(sc[s][B>>4]<<4);}
int normg(int B){for(int i=0;i<4;i++){int c=(B>>(2*i))&3;if(c)return scaleg(inv[c],B);}return 0;}
void extsetup(){
 for(int x=0;x<16;x++)for(int y=0;y<16;y++)dot4[x][y]=dot(x,y);
 for(int a=0;a<64;a++)for(int x=0;x<16;x++)mvs[a][x]=mv(a,x);
 for(int B=0;B<256;B++)for(int x=0;x<16;x++){
  mvg[B][x]=sc[x&3][B&15]^sc[x>>2][B>>4];
  mtg[B][x]=dot(B&15,x)|(dot(B>>4,x)<<2);
 }
 for(int w=1;w<16;w++)for(int z=1;z<16;z++){
  int x=w&3?w&3:w>>2;if(x!=1)continue;
  pairdir.push_back(w|(z<<4));
 }
 for(int w=1;w<16;w++)for(int z=1;z<16;z++)for(int u=0;u<16;u++)for(int v=0;v<16;v++){
  int a=dot4[w][u]^dot4[z][v],x=u|(v<<4);
  for(int t=0;t<4;t++)if(a!=t)masks[w][z][t][x>>6]|=1ull<<(x&63);
 }
 for(int x=1;x<16;x++)for(int y=0;y<16;y++){
  int j=0;for(int a=0;a<64;a++)if(mvs[a][x]==y)rhsC[x][y][j++]=a;assert(j==4);
 }
 for(int B:gl2)if(normg(B)==B)projB.push_back(B);
 assert(pairdir.size()==75&&projB.size()==60);
}
vector<BC> precompute(int p){
 vector<BC> list;for(int B:projB){
  vector<BC> local(64);for(int C=0;C<64;C++){local[C].B=B;local[C].C=C;}
  for(int x:pairdir){int w=x&15,z=x>>4;for(int a:rhsC[w][mvg[B][z]]){
   int r=mtg[B][w]^mvs[app(p,a)][z];for(int c:rhsC[z][r])local[c].eq.push_back({(uint8_t)a,(uint8_t)w,(uint8_t)z});
  }}
  for(auto &l:local)list.push_back(move(l));
 }return list;
}
int det5(int A,int C,int B,int u,int v,int b){
 int d[5]={A&3,A>>4,C&3,C>>4,b};
 int e[5][5]={{0,(A>>2)&3,B&3,(B>>4)&3,u&3},{0,0,(B>>2)&3,B>>6,u>>2},{0,0,0,(C>>2)&3,v&3},{0,0,0,0,v>>2},{0,0,0,0,0}};
 int ans=1;for(int i=0;i<5;i++)ans=mul[ans][d[i]];
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(e[i][j]){
  int x=mul[e[i][j]][e[i][j]],y=x;for(int k=0;k<5;k++)if(k!=i&&k!=j)y=mul[y][d[k]];ans^=y;
  for(int k=i+1;k<5;k++)if(k!=j)for(int l=k+1;l<5;l++)if(l!=j&&e[k][l]){int r=10-i-j-k-l;ans^=mul[mul[x][mul[e[k][l]][e[k][l]]]][d[r]];}
 }return ans;
}
struct Ext{int B,C,u,v,b;};
uint64_t tested=0;
vector<Ext> extensions(Core co,const vector<BC>&list,bool stopfirst=false){
 int U[64],V[64],D[64],b0[64];for(int a=0;a<64;a++){U[a]=applyU(co.u,a);D[a]=app(co.p,a);V[a]=applyU(co.v,D[a]);b0[a]=applyb(co.b,a);}
 vector<Ext> ext;
 for(auto &bc:list){
  Bits s={~0ull,~0ull,~0ull,~0ull};for(auto e:bc.eq){int t=dot4[e.w][U[e.a]]^dot4[e.z][V[e.a]];auto &m=masks[e.w][e.z][t];for(int i=0;i<4;i++)s[i]&=m[i];if(!(s[0]|s[1]|s[2]|s[3]))break;}
  for(int i=0;i<4;i++)while(s[i]){int x=__builtin_ctzll(s[i])+64*i;s[i]&=s[i]-1;int u=x&15,v=x>>4;
   for(int b=0;b<4;b++){
    tested++;bool good=1;for(int a=0;a<64;a++)if(!det5(a,bc.C^D[a],bc.B,u^U[a],v^V[a],b^b0[a])){good=0;break;}
    if(good){ext.push_back({bc.B,bc.C,u,v,b});if(stopfirst)return ext;}
   }
  }
 }return ext;
}
int key(Core c){return c.u|(c.v<<8)|(c.b<<16);}
vector<Core> coreOrbits(int p,const vector<Core>&r){
 struct GH {int g,h;array<int,64> gin,hin;}; vector<GH> stab;
 for(int i=0;i<180;i++)for(int j=0;j<180;j++)if(comp(cong[j],p)==comp(p,cong[i])){
  GH z;z.g=gl2[i];z.h=gl2[j];for(int a=0;a<64;a++){z.gin[app(cong[i],a)]=a;z.hin[app(cong[j],a)]=a;}stab.push_back(z);
 }
 unordered_set<int> alive;for(auto c:r)alive.insert(key(c));auto all=alive;vector<Core> reps;vector<int> sizes;
 for(auto c:r)if(alive.count(key(c))){reps.push_back(c);int count=0;
  for(auto &gh:stab)for(int t=1;t<4;t++){
   auto u=[&](int a){return sc[t][mtg[gh.g][applyU(c.u,gh.gin[a])]];};
   auto v=[&](int a){return sc[t][mtg[gh.h][applyU(c.v,gh.hin[a])]];};
   int w=u(17),z=v(17);int u1=u(1)^mv(1,w),u4=u(4)^mv(4,w),v1=v(1)^mv(1,z),v4=v(4)^mv(4,z);
   int b=0;for(int i=0;i<3;i++){int a=1<<(2*i),d=app(p,a);int val=mul[mul[t][t]][applyb(c.b,gh.gin[a])]^dot(w,mv(a,w))^dot(z,mv(d,z));b|=val<<(2*i);}
   Core d{p,u1|(u4<<4),v1|(v4<<4),b};assert(all.count(key(d)));count+=alive.erase(key(d));
  }assert(count>0);sizes.push_back(count);
 }assert(alive.empty());map<int,int> hist;for(int s:sizes)hist[s]++;cout<<"stabilizer "<<stab.size()<<" core orbits "<<reps.size()<<" histogram ";for(auto [k,v]:hist)cout<<k<<":"<<v<<" ";cout<<endl;return reps;
}
int gauss5(int A,int C,int B,int u,int v,int b){int M[5][5]={{A&3,(A>>2)&3,B&3,(B>>4)&3,u&3},{(A>>2)&3,A>>4,(B>>2)&3,B>>6,u>>2},{B&3,(B>>2)&3,C&3,(C>>2)&3,v&3},{(B>>4)&3,B>>6,(C>>2)&3,C>>4,v>>2},{u&3,u>>2,v&3,v>>2,b}};int d=1;for(int j=0;j<5;j++){int k=j;while(k<5&&!M[k][j])k++;if(k==5)return 0;for(int l=0;l<5;l++)swap(M[j][l],M[k][l]);int t=M[j][j];d=mul[d][t];for(int i=j+1;i<5;i++){int s=mul[M[i][j]][inv[t]];for(int l=j;l<5;l++)M[i][l]^=mul[s][M[j][l]];}}return d;}
int main(int argc,char**argv){setup();extsetup();mt19937 rng(0x7ab5);for(int i=0;i<100000;i++){int A=rng()%64,C=rng()%64,B=rng()%256,u=rng()%16,v=rng()%16,b=rng()%4;assert(det5(A,C,B,u,v,b)==gauss5(A,C,B,u,v,b));}auto P=porbits();int pi=argc>1?atoi(argv[1]):-1,offset=argc>2?atoi(argv[2]):0,count=argc>3?atoi(argv[3]):10000000;
 for(int j=0;j<(int)P.size();j++)if(pi==-1||pi==j){int p=P[j];auto r=cores(p);cout<<"p "<<p<<" cores "<<r.size()<<endl;auto R=coreOrbits(p,r);if(count==0)continue;auto l=precompute(p);int success=0;uint64_t start=tested;for(int i=offset;i<min((int)R.size(),offset+count);i++){auto c=R[i];auto E=extensions(c,l);assert(E.size()<=1);if(!E.empty()){success++;cout<<"CORE "<<i<<" "<<c.u<<" "<<c.v<<" "<<c.b<<" ext "<<E.size()<<endl;for(auto e:E)cout<<"E "<<e.B<<" "<<e.C<<" "<<e.u<<" "<<e.v<<" "<<e.b<<endl;}if(i%100==99)cerr<<"progress "<<p<<" "<<i+1<<" tested "<<tested-start<<" success "<<success<<endl;}
 cout<<"finished "<<p<<" tested "<<tested-start<<" successful "<<success<<endl;}
}
