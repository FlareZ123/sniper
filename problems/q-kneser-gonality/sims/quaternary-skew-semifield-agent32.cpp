#include <bits/stdc++.h>
using namespace std; using U=uint16_t;
const int N=5,Q=1024,NB=10;
int fm[4][4]={{0,0,0,0},{0,1,2,3},{0,2,3,1},{0,3,1,2}},inv[4]={0,1,3,2},sq[4]={0,1,3,2};
U sm[4][Q];
using Mat=array<U,NB>;
int degree(int f){return f?((31-__builtin_clz((unsigned)f))/2):-1;}
int skewmul(int a,int b){int c=0;for(int i=0;i<=degree(a);i++)for(int j=0;j<=degree(b);j++)c^=fm[(a>>(2*i))&3][(i&1)?sq[(b>>(2*j))&3]:(b>>(2*j))&3]<<(2*(i+j));return c;}
int rem(int a,int f){int n=degree(f);assert((f>>(2*n))==1);while(degree(a)>=n){int d=degree(a),c=(a>>(2*d))&3;a^=skewmul(c<<(2*(d-n)),f);}return a;}
int norm(int a){for(int i=0;i<N;i++)if(a>>(2*i)&3)return sm[inv[a>>(2*i)&3]][a];return 0;}
vector<pair<int,int>> pairs;vector<int> lines;
void setup(){for(int s=0;s<4;s++)for(int a=0;a<Q;a++)for(int i=0;i<N;i++)sm[s][a]|=fm[s][a>>(2*i)&3]<<(2*i);for(int a=1;a<Q;a++)if(norm(a)==a)lines.push_back(a);assert(lines.size()==341);
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){vector<pair<int,int>> free;for(int c=i+1;c<N;c++)if(c!=j)free.push_back({0,c});for(int c=j+1;c<N;c++)free.push_back({1,c});for(int z=0;z<(1<<(2*free.size()));z++){int a=1<<(2*i),b=1<<(2*j);for(int t=0;t<(int)free.size();t++)(free[t].first?b:a)^=((z>>(2*t))&3)<<(2*free[t].second);pairs.push_back({a,b});}}assert(pairs.size()==5797);}
vector<int> irreducibles(){vector<int> ok(Q,1);for(int i=1;i<N;i++)for(int a=1<<(2*i);a<2*(1<<(2*i));a++)for(int b=1<<(2*(N-i));b<2*(1<<(2*(N-i)));b++){int f=skewmul(a,b);assert(degree(f)==N&&f>>10==1);ok[f&(Q-1)]=0;}vector<int> reps;int total=accumulate(ok.begin(),ok.end(),0);cout<<"irreducible "<<total<<endl;for(int a=0;a<Q;a++)if(ok[a]){reps.push_back(a);set<int>orb;for(int e=0;e<2;e++)for(int c=1;c<4;c++){int v=0;for(int i=0;i<N;i++){int b=(a>>(2*i))&3;if(e)b=sq[b];if(!(i&1))b=fm[b][inv[c]];v|=b<<(2*i);}orb.insert(v);}for(int b:orb){assert(ok[b]);ok[b]=0;}cout<<"rep "<<a<<" orbit "<<orb.size()<<endl;}return reps;}
U mv(const Mat&M,int x){int y=0;while(x){int i=__builtin_ctz(x);y^=M[i];x&=x-1;}return y;}
Mat comp(const Mat&A,const Mat&B){Mat R{};for(int i=0;i<NB;i++)R[i]=mv(A,B[i]);return R;}
Mat invert(const Mat&M){Mat basis{},pre{},R{};for(int i=0;i<NB;i++){int x=M[i],p=1<<i;while(x){int j=31-__builtin_clz(x);if(!basis[j]){basis[j]=x;pre[j]=p;break;}x^=basis[j];p^=pre[j];}assert(x);}for(int i=0;i<NB;i++){int x=1<<i,p=0;while(x){int j=31-__builtin_clz(x);x^=basis[j];p^=pre[j];}R[i]=p;assert(mv(M,p)==(1<<i));}return R;}
Mat E[Q],Ei[Q];
void eval(int f){int F=f|Q;for(int x=1;x<Q;x++){for(int i=0;i<NB;i++)E[x][i]=rem(skewmul(x,1<<i),F);Ei[x]=invert(E[x]);}}
struct Basis{array<U,N>b{};int d=0;bool add(int x){while(x){int i=(31-__builtin_clz(x))/2,c=x>>(2*i)&3;if(!b[i]){b[i]=sm[inv[c]][x];d++;return true;}x^=sm[c][b[i]];}return false;}bool has(int x)const{while(x){int i=(31-__builtin_clz(x))/2,c=x>>(2*i)&3;if(!b[i])return false;x^=sm[c][b[i]];}return true;}};
uint64_t tests=0,closures=0,small=0;
bool close(Basis&B,const Mat&T){for(;;){int d=B.d;for(int a:B.b)if(a){B.add(mv(T,a));if(B.d>3)return false;B.add(mv(T,sm[2][a]));if(B.d>3)return false;}if(B.d==d)return true;}}
bool test(int f,int x,int y){tests++;Mat T=comp(E[y],Ei[x]);vector<Basis> sub;for(int v:lines){closures++;Basis B;B.add(v);if(!close(B,T))continue;small++;if(B.d==3){cout<<"FOUND f "<<f<<" W "<<x<<" "<<y<<" U";for(int a:B.b)if(a)cout<<" "<<a;cout<<endl;return true;}bool exists=0;for(auto&C:sub){if(C.has(v)){exists=1;break;}}if(!exists)sub.push_back(B);}
 for(int i=0;i<(int)sub.size();i++)for(int j=0;j<i;j++){Basis B=sub[i];for(int a:sub[j].b)if(a)B.add(a);if(B.d==3)return true;if(B.d==2)for(int k=0;k<j;k++){Basis C=B;for(int a:sub[k].b)if(a)C.add(a);if(C.d==3)return true;}}return false;}
struct Space3{array<U,3>b;array<U,64> vec;array<U,16> reps;array<uint8_t,Q> mask;};
vector<Space3> us;
void subspaces(){for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++){array<int,3> piv{i,j,k};vector<pair<int,int>> free;for(int a=0;a<3;a++)for(int b=piv[a]+1;b<N;b++)if(find(piv.begin(),piv.end(),b)==piv.end())free.push_back({a,b});for(int z=0;z<(1<<(2*free.size()));z++){Space3 u;u.mask.fill(0);for(int a=0;a<3;a++)u.b[a]=1<<(2*piv[a]);for(int t=0;t<(int)free.size();t++)u.b[free[t].first]^=((z>>(2*t))&3)<<(2*free[t].second);for(int t=0;t<64;t++){int x=sm[t&3][u.b[0]]^sm[(t>>2)&3][u.b[1]]^sm[t>>4][u.b[2]];u.vec[t]=x;u.mask[x]=1;}array<uint8_t,Q>seen{};int p=0;for(int x=0;x<Q;x++)if(!seen[x]){assert(p<16);u.reps[p++]=x;for(int y:u.vec)seen[x^y]=1;}assert(p==16);us.push_back(move(u));}}assert(us.size()==5797);}
U ev[Q][Q];
void inverseEv(int f){eval(f);for(int a=1;a<Q;a++){array<uint8_t,Q>seen{};seen[0]=1;for(int x=1;x<Q;x++){int y=mv(E[x],a);assert(!seen[y]);seen[y]=1;ev[a][y]=x;}}}
uint64_t tests2=0,passed1=0,passed2=0;
bool testinverse(int f){inverseEv(f);for(auto[x,y]:pairs){array<U,Q>g{};array<uint8_t,Q>seen{};for(int a=0;a<Q;a++){assert(!seen[ev[a][x]]);seen[ev[a][x]]=1;g[ev[a][x]]=ev[a][y];}for(auto&u:us){int a=u.b[0],b=u.b[1],c=u.b[2];for(int t:u.reps){if(!t)continue;tests2++;int s=g[t];if(!u.mask[s^g[t^a]])continue;passed1++;if(!u.mask[s^g[t^b]]||!u.mask[s^g[t^c]])continue;passed2++;bool ok=true;for(int v:u.vec)if(!u.mask[s^g[t^v]]){ok=false;break;}if(ok){cout<<"FOUND f "<<f<<" W "<<x<<" "<<y<<" U "<<a<<" "<<b<<" "<<c<<" offset "<<t<<" "<<s<<endl;return true;}}}}return false;}
int main(int argc,char**argv){setup();bool direct=argc>1&&string(argv[1])=="direct";if(!direct)subspaces();auto reps=irreducibles();assert(reps.size()==36);int l=argc>2?atoi(argv[2]):0,r=argc>3?atoi(argv[3]):reps.size();for(int i=l;i<min(r,(int)reps.size());i++){int f=reps[i];if(direct){eval(f);for(auto[x,y]:pairs)if(test(f,x,y)){cout<<"FOUND"<<endl;return 1;}cout<<"through "<<i<<" f "<<f<<" tests "<<tests<<" closures "<<closures<<" small "<<small<<endl;}else{if(testinverse(f))return 1;cout<<"through "<<i<<" f "<<f<<" tests "<<tests2<<" pass1 "<<passed1<<" pass3 "<<passed2<<endl;}}cout<<"NO SOLUTION reps "<<l<<" "<<r<<" direct tests "<<tests<<" closures "<<closures<<" small "<<small<<" inverse tests "<<tests2<<" pass1 "<<passed1<<" pass3 "<<passed2<<endl;}
