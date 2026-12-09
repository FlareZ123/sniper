/* Exact determinant recognition over F9, plus reproducible random search over
   F3^11 and base change. Include the independent ternary tensor lookup.
   g++ -O3 -march=native -std=c++17 -fopenmp rank8_basechange.cpp -o rank8_basechange
   OMP_NUM_THREADS=4 ./rank8_basechange f trial_count seed
*/
#ifdef main
#undef main
#define A25_RENAME_BASECHANGE
#endif
#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
#ifdef A25_RENAME_BASECHANGE
#define main rank8_basechange_unused_main
#endif
struct E9 {int a[9][9],m[9][9],n[9],inv[9];E9(){for(int x=0;x<9;x++)for(int y=0;y<9;y++){a[x][y]=(x%3+y%3)%3+3*((x/3+y/3)%3);m[x][y]=mod(x%3*(y%3)-x/3*(y/3))+3*mod(x%3*(y/3)+x/3*(y%3));}for(int x=0;x<9;x++)for(int y=0;y<9;y++){if(a[x][y]==0)n[x]=y;if(m[x][y]==1)inv[x]=y;}for(int x=1;x<9;x++)assert(m[x][inv[x]]==1);}int sub(int x,int y)const{return a[x][n[y]];}int mul3(int x,int y,int z)const{return m[m[x][y]][z];}int mul4(int x,int y,int z,int w)const{return m[mul3(x,y,z)][w];}} F9;
struct Real9 {
 int t[16],p[6],mat[4][4]={};
 static constexpr int edges[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}};
 int state[6],ds[4],uf[4],tree[6];
 bool detcheck(){auto &f=F9;int d=f.a[f.a[f.m[p[0]][p[5]]][f.m[p[1]][p[4]]]][f.m[p[2]][p[3]]];int v[]={1,2,3};do{d=f.sub(d,f.mul4(mat[0][v[0]],mat[v[0]][v[1]],mat[v[1]][v[2]],mat[v[2]][0]));}while(next_permutation(v,v+3));return d==t[15];}
 bool tr(int i,int j,int k){auto &f=F9;return f.a[f.mul3(mat[i][j],mat[j][k],mat[k][i])][f.mul3(mat[i][k],mat[k][j],mat[j][i])]==t[(1<<i)|(1<<j)|(1<<k)];}
 bool completeTri(int e){if(e==3)return tr(0,1,2);if(e==4)return tr(0,1,3);if(e==5)return tr(0,2,3)&&tr(1,2,3);return true;}
 bool vals(int e){if(e==6)return detcheck();int i=edges[e][0],j=edges[e][1],s=state[e];if(!s){mat[i][j]=mat[j][i]=0;return completeTri(e)&&vals(e+1);}int top=tree[e]?1:8;for(int a=1;a<=top;a++){mat[i][j]=(s&1)?a:0;mat[j][i]=s==3?F9.m[p[e]][F9.inv[a]]:s==2?a:0;if(completeTri(e)&&vals(e+1))return true;}return false;}
 int root(int i){while(i!=uf[i])i=uf[i];return i;}
 bool supp(int e){if(e==6){iota(uf,uf+4,0);for(int k=0;k<6;k++){int i=edges[k][0],j=edges[k][1];tree[k]=0;if(state[k]){int x=root(i),y=root(j);if(x!=y)tree[k]=1,uf[x]=y;}}return vals(0);}if(p[e]){state[e]=3;return supp(e+1);}for(int s=0;s<3;s++){state[e]=s;if(supp(e+1))return true;}return false;}
 bool real(W a,W b){auto &f=F9;int k=__builtin_ctz((a|a>>16|b|b>>16)&LOW);int c=at(a,k)+3*at(b,k);a=perm(a,k);b=perm(b,k);for(int i=0;i<16;i++)t[i]=f.m[at(a,i)+3*at(b,i)][f.inv[c]];assert(t[0]==1);for(int i=0;i<4;i++){int v=t[1<<i];for(int j=0;j<16;j++)if(j>>i&1)t[j]=f.sub(t[j],f.m[v][t[j^(1<<i)]]);}for(int e=0;e<6;e++){int s=(1<<edges[e][0])|(1<<edges[e][1]);p[e]=f.n[t[s]];}return supp(0);}
};
struct EResult{bool good;int count;W a,b;array<int,16> mat;};
EResult change9(const vector<W>&K){auto S=span(K);Real9 R;int n=0;for(size_t i=1;i<S.size();i++){int k=i;while(k%3==0)k/=3;if(k%3!=1)continue;n++;if(R.real(S[i],0)){EResult v{false,n,S[i],0,{}};for(int i=0;i<4;i++)for(int j=0;j<4;j++)v.mat[4*i+j]=R.mat[i][j];return v;}}for(size_t i=0;i<S.size();i++)for(size_t j=1;j<S.size();j++){int a=i,b=j;while(a%3==0&&b%3==0)a/=3,b/=3;if(a%3!=1||b%3)continue;n++;if(R.real(S[i],S[j])){EResult v{false,n,S[i],S[j],{}};for(int i=0;i<4;i++)for(int j=0;j<4;j++)v.mat[4*i+j]=R.mat[i][j];return v;}}assert(n==(int)((S.size()*S.size()-1)/8));return {true,n,0,0,{}};}
struct LogField:Field{vector<int> log;vector<W> exp,packf;LogField(W f):Field(f),log(P(11),-1),exp(P(11)-1),packf(P(11)){int order=P(11)-1;vector<int> factors;int n=order;for(int p=2;p*p<=n;p++)if(n%p==0){factors.push_back(p);while(n%p==0)n/=p;}if(n>1)factors.push_back(n);W g=0;for(int c=3;c<P(11);c++){W v=pack(c);bool ok=true;for(int p:factors)if(pow(v,order/p)==1){ok=false;break;}if(ok){g=v;break;}}assert(g);W x=1;for(int i=0;i<order;i++){int c=code(x);assert(log[c]==-1);log[c]=i;exp[i]=x;x=Field::mm(x,g);}assert(x==1);for(int i=0;i<P(11);i++)packf[i]=pack(i);cerr<<"primitive generator="<<code(g)<<"\n";}W mm(W a,W b)const{if(!a||!b)return 0;int x=log[code(a)]+log[code(b)],N=P(11)-1;return exp[x>=N?x-N:x];}};
Map kernel(const LogField&F,const array<W,4>&r,bool abort){Map m;W C[16]={1};for(int i=0;i<4;i++)for(int j=0;j<(1<<i);j++)C[j|(1<<i)]=F.mm(C[j],r[i]);vector<W> S{0};for(int s=0;s<16;s++){size_t n=m.ker.size();m.insert(C[s],mon(s));if(abort&&m.ker.size()>n){W x=m.ker.back();int sz=S.size();for(W z:S)if(realtab[code(add(z,x))]){m.rank=-1;return m;}S.resize(3*sz);for(int j=0;j<sz;j++)S[sz+j]=add(S[j],x),S[2*sz+j]=sub(S[j],x);}}return m;}
bool all3(const vector<W>&K){for(W x:span(K))if(x){W supp=(x|x>>16)&LOW;for(int i=0;i<4;i++){W mask=0;for(int j=0;j<16;j++)if(j>>i&1)mask|=mon(j);
 if(!(supp&mask)||!(supp&~mask))return false;
 W a=x& (mask|(mask<<16)),b=x&((~mask&LOW)|((~mask&LOW)<<16));a>>=1<<i;if(a==b||a==neg(b))return false;
 }}return true;}
uint64_t splitmix(uint64_t x){x+=0x9e3779b97f4a7c15ull;x=(x^(x>>30))*0xbf58476d1ce4e5b9ull;x=(x^(x>>27))*0x94d049bb133111ebull;return x^(x>>31);}
int main(int argc,char**argv){setup();realsetup();assert(argc>=4);int f=atoi(argv[1]);assert(irr(pack(f)));LogField F(pack(f));uint64_t n=stoull(argv[2]),seed=stoull(argv[3]);array<W,4> old={pack(3),pack(36),pack(146481),pack(107370)};if(f==143974){auto m=kernel(F,old,true);assert(m.rank==11&&m.ker.size()==5&&all3(m.ker));auto z=change9(m.ker);assert(!z.good);cerr<<"known rank8 witness fails F9 at "<<z.count<<"\n";}atomic<uint64_t> good3(0),win(0),max9(0);double st=omp_get_wtime();
 #pragma omp parallel for schedule(static)
 for(uint64_t i=0;i<n;i++){uint64_t s=splitmix(seed+i);array<W,4> r={mon(1),0,0,0};for(int j=1;j<4;j++){s=splitmix(s);r[j]=F.packf[3+s%(P(11)-3)];}auto m=kernel(F,r,true);if(m.rank<0)continue;good3++;if(!all3(m.ker))continue;win++;auto z=change9(m.ker);uint64_t k=max9.load();while(k<(uint64_t)z.count&&!max9.compare_exchange_weak(k,z.count)){}
 #pragma omp critical
 {cout<<"BASE3 "<<i<<" f="<<f<<" ratios=";for(W x:r)cout<<code(x)<<",";cout<<" dim="<<m.ker.size()<<" base9="<<z.good<<" tested="<<z.count<<" tensor="<<code(z.a)<<","<<code(z.b)<<" matrix=";for(int a:z.mat)cout<<a<<",";cout<<endl;}
 }
 cerr<<"DONE f="<<f<<" seed="<<seed<<" trials="<<n<<" good3="<<good3<<" all3="<<win<<" max9="<<max9<<" seconds="<<omp_get_wtime()-st<<"\n";
}
