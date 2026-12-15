#define main ninepure_reference_main
#include "pairfree_rank3_ninepure129.cpp"
#undef main

Local canon(Local l){
 Local best=l;
 array<int,3> p{1,2,3};
 do{for(int w=0;w<4;w++)for(int t=0;t<8;t++){
 Local b;for(int j=0;j<4;j++)b[j]={hmap(l[j].first,p,w,t),vmap(l[j].second,p)};
 sort(b.begin(),b.begin()+3);best=min(best,b);
 }}while(next_permutation(p.begin(),p.end()));
 return best;
}
State makeState(Local l){
 State a{};for(int i=0;i<4;i++){a.h[i]=l[i].first;a.v[i]=l[i].second;a.T=sum(a.T,a.v[i]);}for(int i=0;i<3;i++)a.puremask|=1<<a.h[i];
 for(int m=0;m<16;m++){int x=0;for(int i=0;i<4;i++)if(m>>i&1)x=gadd[x][27*a.h[i]+a.v[i]];if(pc(m)&1)a.o.set(x);else a.e.set(x);}
 a.E=items(a.e);a.O=items(a.o);return a;
}
struct Two{int h,k,u,v,sc;Bits e,o;uint32_t valmask;};
vector<Two> twos[27];
bool cap2(const State&a,const State&b,const Two&c){
 int pv[24]={};
 for(int j=0;j<3;j++){pv[a.h[j]]=a.v[j];pv[8+b.h[j]]=b.v[j];}
 pv[16+c.h]=c.u;pv[16+c.k]=c.v;
 for(int i=0;i<192;i++){
 bool bad[2]={};
 for(int j=0;j<2;j++){int t[7],n=0;for(int u:Es[j][i])if(pv[u])t[n++]=pv[u];bad[j]=n>=4||(n==3&&perm3(t[0],t[1],t[2])==0);}
 if(bad[0]&&bad[1])return false;
 }
 return true;
}
bool badtrip2(const State&a,const State&b,const Two&c){
 int h[11]={1,2,3},v[11]={1,3,9},p=3;
 for(int j=0;j<3;j++){h[p]=gb[a.h[j]];v[p++]=a.v[j];}
 for(int j=0;j<3;j++){h[p]=gb[8+b.h[j]];v[p++]=b.v[j];}
 h[p]=gb[16+c.h];v[p++]=c.u;h[p]=gb[16+c.k];v[p++]=c.v;
 assert(p==11);
 for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)for(int k=j+1;k<p;k++)if((h[i]^h[j]^h[k])<4&&sum(sum(v[i],v[j]),v[k])==0)return true;
 return false;
}

struct Part{int type,n;array<int,3> h;array<int,3> p;};
vector<Part> parts[8][8][2];
void makeParts(){
 for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){
 int r=255^(1<<h)^(1<<k);
 auto geth=[](int m){int x=0;for(int i=0;i<8;i++)if(m>>i&1)x^=i;return x;};
 for(int m=r;m;m=(m-1)&r){
  int n=r^m;
  if(pc(m)==3&&pc(n)==3&&m<n)parts[h][k][1].push_back({0,2,{geth(m),geth(n),0},{1,1,0}});
  if(pc(m)==2&&pc(n)==4)parts[h][k][1].push_back({1,2,{geth(m),geth(n),0},{0,0,0}});
  if(pc(m)==2){for(int l=n;l;l=(l-1)&n)if(pc(l)==2){
   int o=n^l;if(m<l&&l<o)parts[h][k][0].push_back({2,3,{geth(m),geth(l),geth(o)},{0,0,0}});
  }}
 }
 assert(parts[h][k][1].size()==25&&parts[h][k][0].size()==15);
 }
}
bool testPart(const Two&c,int t,const Part&p,vector<int> vv,const Bits&be,const Bits&bo){
 int vals[5]={27*c.h+c.u,27*c.k+c.v,0,0,0},par[5]={1,1,0,0,0};
 for(int i=0;i<p.n;i++){vals[i+2]=27*p.h[i]+vv[i];par[i+2]=p.p[i];}
 int n=p.n+2;
 for(int m=1;m<(1<<n)-1;m++){
 int x=0,y=0;for(int i=0;i<n;i++)if(m>>i&1){x=gadd[x][vals[i]];y^=par[i];}
 if((y?bo:be)[x])return false;
 }
 return true;
}
int parttest(const Two&c,int t,const Bits&be,const Bits&bo,uint64_t &attempts){
 int rem=sum(t,neg3[sum(c.u,c.v)]),scalar=c.sc==0?1:2;
 vector<int> v;
 for(int i=0;i<27;i++)if(perm3(c.u,c.v,i)==scalar)v.push_back(i);
 assert(v.size()==9);
 int result=0;
 for(auto&p:parts[c.h][c.k][c.sc]){
 if(result>>p.type&1)continue;
 for(int i:v){
 if(p.n==2){
 int j=sum(rem,neg3[i]);assert(perm3(c.u,c.v,j)==scalar);attempts++;
 if(testPart(c,t,p,{i,j},be,bo)){result|=1<<p.type;break;}
 }else{
 for(int j:v){int k=sum(rem,neg3[sum(i,j)]);assert(perm3(c.u,c.v,k)==scalar);attempts++;
 if(testPart(c,t,p,{i,j,k},be,bo)){result|=1<<p.type;break;}}
 if(result>>p.type&1)break;
 }
 }
 }
 return result;
}

using Key=array<int,25>;
struct Sym{array<int,24> inv;array<int,27> v;};
vector<Sym> syms;
void makeSyms(){
 array<int,3> p{1,2,3};
 do{for(int w=0;w<4;w++)for(int t=0;t<8;t++)for(int u=0;u<8;u++)for(int sw=0;sw<2;sw++){
 Sym s;for(int x=0;x<27;x++)s.v[x]=vmap(x,p);
 int T[3]={t,u,t^u};
 for(int g=0;g<3;g++)for(int h=0;h<8;h++){
 int gg=g<2?(g^sw):g;s.inv[8*gg+hmap(h,p,w,T[g])]=8*g+h;
 }syms.push_back(s);
 }}while(next_permutation(p.begin(),p.end()));
 assert(syms.size()==3072);
}
Key makeKey(const State&a,const State&b,const Two&c){
 Key k{};for(int j=0;j<3;j++){k[a.h[j]]=a.v[j];k[8+b.h[j]]=b.v[j];}
 k[16+c.h]=c.u;k[16+c.k]=c.v;k[24]=c.sc;
 return k;
}
Key canonKey(Key k){
 Key best=k;
 for(auto&s:syms){for(int i=0;i<24;i++){int v=s.v[k[s.inv[i]]];if(v>best[i])break;if(v<best[i]){for(int j=0;j<24;j++)best[j]=s.v[k[s.inv[j]]];break;}}}
 return best;
}
int qa[9][9],qn[9],phiq[6561];
int phi4(int a,int b,int c,int d){return phiq[a+9*b+81*c+729*d];}
void qinit(){
 for(int a=0;a<9;a++){qn[a]=(3-a%3)%3+3*((3-a/3)%3);for(int b=0;b<9;b++)qa[a][b]=(a%3+b%3)%3+3*((a/3+b/3)%3);}
 for(int a=0;a<9;a++)for(int b=0;b<9;b++)for(int c=0;c<9;c++)for(int d=0;d<9;d++){
 array<int,9> p{1,0,0,0,0,0,0,0,0};for(int z:{a,b,c,d}){
 array<int,9> n{};for(int i=0;i<9;i++){if(i%3<2)n[i+1]=(n[i+1]+p[i]*(z%3))%3;if(i/3<2)n[i+3]=(n[i+3]+p[i]*(z/3))%3;}p=n;}
 phiq[a+9*b+81*c+729*d]=p[8];
 }}
bool qind(int a,int b){return ((a%3)*(b/3)-(a/3)*(b%3))%3!=0;}
template<size_t N> array<int,N> qcanon(array<int,N> z,bool ordered){
 array<int,N> best{};best.fill(9);
 for(int a:z)for(int b:z)if(qind(a,b)){
 int f[9];for(int i=0;i<3;i++)for(int j=0;j<3;j++)f[(i*(a%3)+j*(b%3))%3+3*((i*(a/3)+j*(b/3))%3)]=i+3*j;
 array<int,N> l;for(int i=0;i<(int)N;i++)l[i]=f[z[i]];if(!ordered)sort(l.begin(),l.end());best=min(best,l);
 }
 return best;
}
vector<array<int,5>> A5,A5norm;
vector<array<int,6>> A6[2];
bool q6partition(const array<int,6>&z,const array<int,6>&a,int sc){
 auto zs=[&](int m){int v=0;for(int i=0;i<6;i++)if(m>>i&1)v=qa[v][z[i]];return v;};
 auto as=[&](int m){int v=0;for(int i=0;i<6;i++)if(m>>i&1)v=(v+a[i])%3;return v;};
 if(sc==1){for(int m=1;m<63;m++)if((pc(m)==2||pc(m)==3)&&!zs(m)&&as(m)==2&&as(63^m)==2)return true;}
 else if(sc==0){for(int m=1;m<63;m++)if(pc(m)==2&&!zs(m)&&as(m)==1)for(int n=1;n<63;n++)if(!(m&n)&&pc(n)==2&&!zs(n)&&as(n)==1&&as(63^m^n)==1)return true;}
 return false;
}
void qcatalogue(){
 set<array<int,5>> norm;
 for(int k=0;k<32768;k++){
 int n=k,t=0;array<int,5> z{};bool ok=true;for(int i=0;i<5;i++){z[i]=1+n%8;n/=8;t=qa[t][z[i]];for(int j=0;j<i;j++)if(qa[z[i]][z[j]]==0)ok=false;}
 if(t||!ok)continue;A5.push_back(z);norm.insert(qcanon(z,true));
 }
 assert(A5.size()==720&&norm.size()==15);A5norm={norm.begin(),norm.end()};
 set<array<int,6>> orbits;
 uint64_t solutions=0;
 for(int k=0;k<262144;k++){
 int n=k,t=0;array<int,6> z{};for(int i=0;i<6;i++){z[i]=1+n%8;n/=8;t=qa[t][z[i]];}
 if(t||!is_sorted(z.begin(),z.end()))continue;
 int bi=-1,bj=-1;for(int i=0;i<6&&bi<0;i++)for(int j=i+1;j<6;j++)if(qind(z[i],z[j])){bi=i;bj=j;break;}
 if(bi<0)continue;
 int P[6][6]={};for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int u[4],m=0;for(int h=0;h<6;h++)if(h!=i&&h!=j)u[m++]=z[h];P[i][j]=P[j][i]=phi4(u[0],u[1],u[2],u[3]);}
 int scalar=-1;
 for(int l=0;l<81;l++){
 int n=l;array<int,6>a{};for(int i=0;i<6;i++)if(i!=bi&&i!=bj){a[i]=n%3;n/=3;}
 bool ok=true;for(int i=0;i<6;i++){int v=0;for(int j=0;j<6;j++)v+=P[i][j]*a[j];if(v%3!=2)ok=false;}
 if(!ok)continue;
 int sc=accumulate(a.begin(),a.end(),0)%3;assert(sc==0||sc==1);assert(scalar==-1||scalar==sc);scalar=sc;
 assert(q6partition(z,a,sc));solutions++;
 }
 if(scalar<0)continue;
 orbits.insert(qcanon(z,false));
 do{A6[scalar].push_back(z);}while(next_permutation(z.begin(),z.end()));
 }
 assert(orbits.size()==6);assert(A6[0].size()+A6[1].size()==23280);
 cout<<"QCAT "<<A5.size()<<" "<<A5norm.size()<<" "<<orbits.size()<<" "<<A6[0].size()<<" "<<A6[1].size()<<" "<<solutions<<endl;
}
struct Node{array<int,9> child{};};
vector<Node> trees[2];
void buildTries(){
 for(int sc=0;sc<2;sc++){
 trees[sc].emplace_back();
 for(auto z:A6[sc]){
 int node=0;for(int i:z){int &c=trees[sc][node].child[i];if(c){node=c;}else{int m=trees[sc].size();c=m;node=m;trees[sc].emplace_back();}}
 }
 }}
struct Term{int c=0;array<int,4> ind{};};
struct Eq{Term a,b;int dep=0;};
vector<Eq> getEqs(const Key&k){
 vector<Eq> es;
 for(int i=0;i<192;i++){
 Term terms[2];bool ok=true;
 for(int j=0;j<2;j++){int n=0,p[7],m=0;for(int x:Es[j][i])if(k[x])p[n++]=k[x];else {if(m<4)terms[j].ind[m]=x;m++;}
 if(n<3){ok=false;break;}if(n==3)terms[j].c=perm3(p[0],p[1],p[2]);
 }
 if(ok){Eq e{terms[0],terms[1],0};for(auto t:terms)if(t.c)for(int x:t.ind)if(x>=16)e.dep|=1<<(x-16);es.push_back(e);}
 }
 return es;
}
inline int eval(const Term&t,const array<int,24>&z){
 if(!t.c)return 0;auto i=t.ind;return t.c*phi4(z[i[0]],z[i[1]],z[i[2]],z[i[3]]);
}
inline bool eqok(const Eq&e,const array<int,24>&z){return (eval(e.a,z)+eval(e.b,z))%3==2;}
vector<Eq> stage[7];
int order[6],firstinds[5],secondinds[5];
uint64_t qnodes=0,qab=0,passedAB=0;

struct LinTerm{int n=0;array<int,7> q{};array<int,3> c{};int p=0;};
struct LinEq{LinTerm a,b;};
vector<LinEq> leqs;
LinTerm getLT(const Key&k,const array<int,7>&s){
 LinTerm t;int pv[7],m=0;
 for(int x:s)if(k[x])pv[t.n++]=k[x];else t.q[m++]=x;
 if(t.n==2)for(int j=0;j<3;j++)t.c[j]=perm3(pv[0],pv[1],j==0?1:j==1?3:9);
 if(t.n==3)t.p=perm3(pv[0],pv[1],pv[2]);return t;
}
void makeLE(const Key&k){
 leqs.clear();
 for(int i=0;i<192;i++){
 auto a=getLT(k,Es[0][i]),b=getLT(k,Es[1][i]);if(a.n>=2&&b.n>=2)leqs.push_back({a,b});
 }
 for(int g=0;g<3;g++)for(int h=0;h<8;h++){
 array<int,7>s{};int n=0;for(int u=0;u<8;u++)if(u!=h)s[n++]=8*g+u;
 auto a=getLT(k,s);LinTerm b;b.n=4;if(a.n>=2)leqs.push_back({a,b});
 }
}
pair<Row,int> rowLT(const LinTerm&t,const array<int,24>&z){
 Row r;
 if(t.n>=4)return {r,0};
 if(t.n==3)return {r,t.p*phi4(z[t.q[0]],z[t.q[1]],z[t.q[2]],z[t.q[3]])%3};
 assert(t.n==2);
 for(int i=0;i<5;i++){
 int u[4],m=0;for(int j=0;j<5;j++)if(i!=j)u[m++]=z[t.q[j]];
 int p=phi4(u[0],u[1],u[2],u[3]);for(int j=0;j<3;j++)r.set(3*t.q[i]+j,p*t.c[j]%3);
 }
 return {r,0};
}
uint64_t qleaves=0,linpasses=0;
bool ltest(const Key&k,const array<int,24>&z){
 qleaves++;
 Basis basis;
 for(auto&e:leqs){auto [r,v]=rowLT(e.a,z);auto [s,w]=rowLT(e.b,z);r.add(s);r.set(72,(8-v-w)%3);basis.add(r);if(!basis.b[72].zero())return false;}
 // full total in L must be -Y=-13.
 int total=13;for(int i=0;i<24;i++)if(k[i])total=sum(total,k[i]);
 for(int j=0;j<3;j++){Row r;for(int i=0;i<24;i++)if(!k[i])r.set(3*i+j,1);r.set(72,coords[neg3[total]][j]);basis.add(r);if(!basis.b[72].zero())return false;}
 linpasses++;return true;
}
Key curkey;

bool qdfs(int sc,int node,int i,array<int,24>&z){
 if(i==6)return ltest(curkey,z);
 for(int v=1;v<9;v++){
 int n=trees[sc][node].child[v];if(!n)continue;z[16+order[i]]=v;qnodes++;
 bool ok=true;for(auto&e:stage[i+1])if(!eqok(e,z)){ok=false;break;}
 if(ok&&qdfs(sc,n,i+1,z))return true;
 }
 return false;
}
bool qtest(const Key&k){
 auto es=getEqs(k);curkey=k;makeLE(k);
 int p=0,q=0,r=0,chosen=0;
 for(int i=0;i<8;i++){if(!k[i])firstinds[p++]=i;if(!k[i+8])secondinds[q++]=i+8;}
 assert(p==5&&q==5);
 for(int i=0;i<6;i++){
 int best=-1,score=-1;
 for(int h=0;h<8;h++)if(!k[16+h]&&!(chosen>>h&1)){
 int s=0;for(auto&e:es)if(e.dep>>h&1){int m=e.dep&~chosen;s+=pc(m)==1?100:pc(m)==2?10:1;}
 if(s>score){best=h;score=s;}
 }
 assert(best>=0);order[i]=best;chosen|=1<<best;
 }
 for(auto&v:stage)v.clear();
 for(auto&e:es){int last=0;for(int i=0;i<6;i++)if(e.dep>>order[i]&1)last=i+1;stage[last].push_back(e);}
 array<int,24> z{};
 for(auto&a:A5norm){
 for(int i=0;i<5;i++)z[firstinds[i]]=a[i];
 for(auto&b:A5){
 for(int i=0;i<5;i++)z[secondinds[i]]=b[i];qab++;
 bool ok=true;for(auto&e:stage[0])if(!eqok(e,z)){ok=false;break;}
 if(!ok)continue;passedAB++;
 if(qdfs(k[24],0,0,z))return true;
 }
 }
 return false;
}

int main(){
 init();setup();makeParts();makeSyms();qinit();qcatalogue();buildTries();for(int i=0;i<216;i++){gneg[i]=27*(i/27)+neg3[i%27];for(int j=0;j<216;j++)gadd[i][j]=27*((i/27)^(j/27))+sum(i%27,j%27);}
 C={0};for(int i=1;i<=3;i++){int n=C.size();for(int j=0;j<n;j++)C.push_back(gadd[C[j]][27*i+(i==1?1:i==2?3:9)]);}
 auto locals=generateLocals();set<Local> rep;
 vector<State> all,first;
 for(auto l:locals){all.push_back(makeState(l));rep.insert(canon(l));}
 for(auto l:rep)first.push_back(makeState(l));
 assert(rep.size()==34);cout<<"REP "<<rep.size()<<endl;
 for(int t=1;t<27;t++){
 for(int h=0;h<8;h++)for(int k=h+1;k<8;k++)for(int u=1;u<27;u++)for(int v=1;v<27;v++){
 if(u==neg3[v]||u==2||u==6||u==18||v==2||v==6||v==18)continue;
 if(!perm3(u,v,1)&&!perm3(u,v,3)&&!perm3(u,v,9))continue;
 int rem=sum(t,neg3[sum(u,v)]),sc=perm3(u,v,rem);
 if(sc==2)continue;
 Two c{h,k,u,v,sc,{},{},(1u<<u)|(1u<<v)};
 int uv=sum(u,v);
 c.e.set(27*(h^k)+uv);c.e.set(27*(h^k)+sum(t,neg3[uv]));
 c.o.set(27*h+u);c.o.set(27*k+v);
 c.o.set(27*h+sum(t,neg3[u]));c.o.set(27*k+sum(t,neg3[v]));
 twos[t].push_back(c);
 }}
 uint64_t pairs=0,ac=0,bc=0,cc=0,dc=0,ec=0;
 uint64_t hist[27][3]={},phist[27][8]={},attempts=0;set<Key> rawkeys;
 for(auto&a:first)for(auto&b:all){
 pairs++;if(opp(a,b))continue;
 int t=neg3[sum(13,sum(a.T,b.T))];
 if(!atom4(a.T,b.T,t))continue;
 Bits ca=mink(C,a.E);Bits na=neg(ca);if((na&b.e)!=Bits(1))continue;
 ac++;
 Bits be=neg(mink(items(ca),b.E));
 Bits bo=neg(mink(items(mink(C,a.O)),b.O));
 uint32_t forb=0;for(int j=0;j<3;j++){forb|=1u<<neg3[a.v[j]];forb|=1u<<neg3[b.v[j]];}
 for(auto&c:twos[t]){
 if((c.valmask&forb)|| (be&c.e).any()||(bo&c.o).any())continue;
 bc++;
 if(!cap2(a,b,c))continue;
 cc++;
 if(badtrip2(a,b,c))continue;
 dc++;hist[t][c.sc]++;int p=parttest(c,t,be,bo,attempts);phist[t][p]++;if(p)rawkeys.insert(makeKey(a,b,c));
 }
 }
 assert(pairs==137904&&ac==18088&&bc==746360&&cc==14640&&dc==11944);cout<<"RESULT "<<pairs<<" "<<ac<<" "<<bc<<" "<<cc<<" "<<dc<<endl;
 for(int t=1;t<27;t++)if(hist[t][0]||hist[t][1]){cout<<"T "<<t<<" "<<hist[t][0]<<" "<<hist[t][1]<<" PART";for(int k=0;k<8;k++)cout<<" "<<phist[t][k];cout<<endl;}cout<<"ATTEMPTS "<<attempts<<endl;
 set<Key> keys;for(auto k:rawkeys)keys.insert(canonKey(k));
 assert(rawkeys.size()==3520&&keys.size()==235);cout<<"KEYS "<<rawkeys.size()<<" "<<keys.size()<<endl;
 int n=0,surv=0;for(auto&k:keys){
 if(qtest(k)){surv++;cout<<"QSURV";for(int v:k)cout<<" "<<v;cout<<endl;}
 n++;if(n%25==0)cout<<"QPROG "<<n<<" "<<surv<<" "<<qab<<" "<<passedAB<<" "<<qnodes<<endl;
 }
 assert(n==235&&surv==0&&qab==2538000&&passedAB==766242&&qnodes==22600417&&qleaves==503&&linpasses==0);cout<<"QRESULT "<<n<<" "<<surv<<" "<<qab<<" "<<passedAB<<" "<<qnodes<<" LEAVES "<<qleaves<<" LINPASS "<<linpasses<<endl;
 cout<<"PASS: no rank-three 3+3+2 pure-core configuration"<<endl;
}
