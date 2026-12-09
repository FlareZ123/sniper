// Independent exact coordinate-basis checker, q=3,4,5.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <tuple>
#include <chrono>
#include <omp.h>
using U64=uint64_t;using U128=__uint128_t;using C=std::array<int,3>;constexpr int M=125;
int q,N,N2,N3,Aut;int fa[5][5],fm[5][5],fn[5];int add[M][M],mul[M][M],neg[M],inv[M],tr[M],frob[6][M],dig[M][3],fun[M][M],base[3],A0,A1,A2;
U128 all,wraplo[3][5],wraphi[3][5];std::vector<int> ulist;std::vector<int> zs[M];std::vector<int> glist[M][5];
int powr(int x,int n){int r=1;while(n){if(n&1)r=mul[r][x];x=mul[x][x];n>>=1;}return r;}
int ev(C c,int x){int a=mul[dig[x][0]][c[0]],b=mul[dig[x][1]][c[1]],d=mul[dig[x][2]][c[2]];return add[add[a][b]][d];}
int enc(C c){return c[0]+N*c[1]+N2*c[2];}
C dec(int c){return{c%N,c/N%N,c/N2};}
C scale(C c,int a){for(int&v:c)v=mul[a][v];return c;}
C plus(C a,C b){for(int i=0;i<3;i++)a[i]=add[a[i]][b[i]];return a;}
int sub(int a,int b){return add[a][neg[b]];}
int rawmul(int a,int b){int c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=fa[c[i+j]][fm[dig[a][i]][dig[b][j]]];int mod[3]={A0,A1,A2};for(int j=4;j>=3;j--)for(int k=0;k<3;k++)c[j-3+k]=fa[c[j-3+k]][fm[fn[c[j]]][mod[k]]];return c[0]+q*c[1]+q*q*c[2];}
int rawadd(int a,int b){return fa[dig[a][0]][dig[b][0]]+q*fa[dig[a][1]][dig[b][1]]+q*q*fa[dig[a][2]][dig[b][2]];}
int ctz(U128 x){auto l=(U64)x;return l?__builtin_ctzll(l):64+__builtin_ctzll((U64)(x>>64));}
int pc(U128 x){return __builtin_popcountll((U64)x)+__builtin_popcountll((U64)(x>>64));}
U128 bit(int k){return U128(1)<<k;}
int weights[3];
U128 perm(U128 b,int shift){if(q==4){ // digitwise GF4 addition is XOR on binary codes
  int k=shift;
  for(int j=0;j<6;j++)if(k>>j&1){U128 lo=0;for(int x=0;x<N;x++)if(!(x>>j&1))lo|=bit(x);b=((b&lo)<<(1<<j))|((b&~lo)>>(1<<j));}
  return b&all;
 }
 for(int j=0;j<3;j++){int k=dig[shift][j];if(k)b=((b&wraplo[j][k])<<(k*weights[j]))|((b&wraphi[j][k])>>((q-k)*weights[j]));}return b;
}
U128 xlo[6];U128 permfast(U128 b,int shift){if(q!=4)return perm(b,shift);for(int j=0;j<6;j++)if(shift>>j&1)b=((b&xlo[j])<<(1<<j))|((b&~xlo[j])>>(1<<j));return b&all;}
void init(int qq){q=qq;assert(q==3||q==4||q==5);N=q*q*q;N2=N*N;N3=N2*N;Aut=q==4?6:3;weights[0]=1;weights[1]=q;weights[2]=q*q;all=(bit(N)-1);
 for(int a=0;a<q;a++)for(int b=0;b<q;b++){if(q!=4){fa[a][b]=(a+b)%q;fm[a][b]=a*b%q;}else{fa[a][b]=a^b;int c=0,x=a,y=b;while(y){if(y&1)c^=x;y>>=1;x<<=1;if(x&4)x^=7;}fm[a][b]=c;}}
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(!fa[a][b])fn[a]=b;
 bool found=false;for(int a=1;a<q&&!found;a++)for(int b=0;b<q&&!found;b++)for(int c=0;c<q&&!found;c++){bool irr=true;for(int x=0;x<q;x++){int y=fa[fa[fm[fm[x][x]][x]][fm[c][fm[x][x]]]][fa[fm[b][x]][a]];if(!y)irr=false;}if(irr){A0=a;A1=b;A2=c;found=true;}}assert(found);
 printf("field q=%d K modulus x^3+%d*x^2+%d*x+%d\n",q,A2,A1,A0);
 for(int x=0;x<N;x++){dig[x][0]=x%q;dig[x][1]=x/q%q;dig[x][2]=x/q/q;neg[x]=fn[dig[x][0]]+q*fn[dig[x][1]]+q*q*fn[dig[x][2]];}
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){add[x][y]=rawadd(x,y);mul[x][y]=rawmul(x,y);fun[x][y]=fa[fa[fm[dig[x][0]][dig[y][0]]][fm[dig[x][1]][dig[y][1]]]][fm[dig[x][2]][dig[y][2]]];}
 for(int x=1;x<N;x++){inv[x]=powr(x,N-2);assert(mul[x][inv[x]]==1);}
 for(int x=0;x<N;x++){for(int k=0;k<Aut;k++){int e=1;for(int j=0;j<k;j++)e*=q==4?2:q;frob[k][x]=powr(x,e);}tr[x]=add[add[x][powr(x,q)]][powr(x,q*q)];assert(tr[x]<q);}
 base[0]=1;base[1]=q;base[2]=q*q;
 for(int x=0;x<N;x++)for(int j=0;j<3;j++)for(int k=0;k<q;k++)if(dig[x][j]+k<q)wraplo[j][k]|=bit(x);else wraphi[j][k]|=bit(x);
 for(int j=0;j<6;j++)for(int x=0;x<N;x++)if(!(x>>j&1))xlo[j]|=bit(x);
 U128 seen=0;for(int u=1;u<N;u++)if(!(seen&bit(u))){ulist.push_back(u);for(int k=0;k<q;k++)seen|=bit(mul[k][u]);U128 zz=0;for(int z=0;z<N;z++)if(!(zz&bit(z))){zs[u].push_back(z);for(int k=0;k<q;k++)zz|=bit(add[z][mul[k][u]]);}assert((int)zs[u].size()==q*q&&zz==all);for(int g=0;g<N;g++)glist[u][fun[g][u]].push_back(g);}
 assert((int)ulist.size()==q*q+q+1);
}
C tf(C c,int lam,int k){C d;for(int j=0;j<3;j++)d[j]=frob[k][ev(c,frob[(Aut-k)%Aut][mul[lam][base[j]]])];return d;}
std::vector<C> qorbits(){std::vector<char> good(N3),seen(N3);int cnt=0;for(int b=0;b<N;b++)for(int c=0;c<N;c++){C Q={1,b,c};bool ok=true;for(int u:ulist)if(!ev(Q,u)){ok=false;break;}if(ok){good[enc(Q)]=1;cnt++;}}assert(cnt==(N-q)*(N-q*q));std::vector<C> out;for(int code=1;code<N3;code++)if(good[code]&&!seen[code]){C Q=dec(code);out.push_back(Q);for(int lam=1;lam<N;lam++)for(int k=0;k<Aut;k++){C d=tf(Q,lam,k);d=scale(d,inv[d[0]]);assert(good[enc(d)]);seen[enc(d)]=1;}}printf("Q normalized %d, orbits %zu\n",cnt,out.size());return out;}
std::vector<C> fmaps;
void initF(){for(int b=0;b<N;b++)for(int c=0;c<N;c++){C F={0,b,c};U128 slopes=0;bool ok=true;for(int u:ulist){int a=mul[ev(F,u)][inv[u]];if(slopes&bit(a)){ok=false;break;}slopes|=bit(a);}if(ok)fmaps.push_back(F);}int expected=N*N-(1+(q-1)*(q*q+q+1)*(q*q+q+1));assert((int)fmaps.size()==expected);printf("F normalized scattered %zu\n",fmaps.size());}
std::vector<C> forbits(C Q,bool allF){if(allF)return fmaps;struct Sym{int lam,k,mu;};std::vector<Sym> syms;for(int lam=1;lam<N;lam++)for(int k=0;k<Aut;k++){C d=tf(Q,lam,k);int mu=d[0];if(scale(d,inv[mu])==Q)syms.push_back({lam,k,mu});}std::vector<char> seen(N3);std::vector<C> out;for(C F:fmaps)if(!seen[enc(F)]){out.push_back(F);for(auto s:syms){C g=scale(tf(F,s.lam,s.k),s.mu);int a=g[0];for(int j=0;j<3;j++)g[j]=sub(g[j],mul[a][base[j]]);for(int c=1;c<q;c++)seen[enc(scale(g,c))]=1;}}for(C F:fmaps)assert(seen[enc(F)]);return out;}
struct Rdata{int code;U128 rmask;std::array<uint8_t,M> ga;};
std::vector<Rdata> rreps(C Q){std::vector<C> trans;for(int c=0;c<N;c++){C t;for(int j=0;j<3;j++)t[j]=neg[add[mul[c][Q[j]]][mul[ev(Q,c)][base[j]]]];trans.push_back(t);}std::sort(trans.begin(),trans.end());trans.erase(std::unique(trans.begin(),trans.end()),trans.end());assert((int)trans.size()==((q==4&&Q==C{1,q,q*q})?1:N));std::vector<char> seen(N3);std::vector<Rdata> out;int reps=0;for(int code=0;code<N3;code++)if(!seen[code]){reps++;C R=dec(code);for(C t:trans)seen[enc(plus(R,t))]=1;U128 bad=0;for(int z=0;z<N;z++)bad|=bit(sub(mul[z][ev(Q,z)],ev(R,z)));if(bad==all)continue;Rdata rr;rr.code=code;rr.rmask=all^bad;for(int a=0;a<N;a++){int h=0;for(int j=0;j<3;j++)h+=weights[j]*tr[mul[a][R[j]]];rr.ga[a]=h;}out.push_back(rr);}assert(reps==N3/(int)trans.size());return out;}
struct Udata{int u,a,nvalid;std::array<uint8_t,M> masks;std::array<U128,M> shift;};
std::vector<Udata> constraints(C Q,C F,bool literal){std::vector<Udata> out;for(int u:ulist){Udata U;U.u=u;U.a=neg[mul[ev(F,u)][inv[u]]];for(int g=0;g<N;g++)U.masks[g]=(1<<q)-1;int qu=ev(Q,u);auto apply=[&](int z){int b=neg[add[ev(F,z)][mul[U.a][z]]],h=fn[tr[mul[b][qu]]],s1=tr[mul[b][ev(Q,z)]];for(int g:glist[u][h])U.masks[g]&=~(1u<<fn[fa[fun[g][z]][s1]]);};if(literal){for(int z=0;z<N;z++)apply(z);}else for(int z:zs[u])apply(z);U128 valid=0;for(int g=0;g<N;g++)if(U.masks[g])valid|=bit(g);U.nvalid=pc(valid);for(int s=0;s<N;s++)U.shift[s]=permfast(valid,neg[s]);out.push_back(U);}std::sort(out.begin(),out.end(),[](auto&x,auto&y){return x.nvalid<y.nvalid;});return out;}
U128 phi[M][32][5];void initphi(){for(int a=0;a<N;a++)for(int r=0;r<N;r++)for(int d=0;d<q;d++){int v=fa[d][tr[mul[a][r]]];for(int mask=0;mask<(1<<q);mask++)if(mask>>v&1)phi[a][mask][d]|=bit(r);}}
struct Counts{U64 maps=0,etas=0,tuples=0,goodR=0;};
Counts search_one(C Q,C F,const std::vector<Rdata>&rs,bool literal){auto us=constraints(Q,F,literal);Counts cc;if(!us[0].nvalid)return cc;for(auto&R:rs){U128 gs=all;for(auto&U:us){gs&=U.shift[R.ga[U.a]];if(!gs)break;}if(!gs)continue;cc.maps++;cc.etas+=pc(gs);bool good=false;while(gs){int g=ctz(gs);gs&=gs-1;auto record=[&](int r,int d){cc.tuples++;good=true;
 #pragma omp critical
 {printf("GOOD Q=%d R=%d r=%d F=%d g=%d d=%d\n",enc(Q),R.code,r,enc(F),g,d);fflush(stdout);}};
 if(literal){U128 rr=R.rmask;while(rr){int r=ctz(rr);rr&=rr-1;for(int d=0;d<q;d++){bool ok=true;for(auto&U:us){int mask=U.masks[add[g][R.ga[U.a]]],c=fa[d][tr[mul[U.a][r]]];if(!(mask>>c&1)){ok=false;break;}}if(ok)record(r,d);}}}else{std::array<U128,5> rr;rr.fill(R.rmask);for(auto&U:us){int mask=U.masks[add[g][R.ga[U.a]]];U128 any=0;for(int d=0;d<q;d++){rr[d]&=phi[U.a][mask][d];any|=rr[d];}if(!any)break;}for(int d=0;d<q;d++)while(rr[d]){int r=ctz(rr[d]);rr[d]&=rr[d]-1;record(r,d);}}
 }if(good)cc.goodR++;}return cc;}
int main(int argc,char**argv){assert(argc>=2);init(atoi(argv[1]));initF();initphi();auto qs=qorbits();int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):qs.size();bool literal=argc>4&&atoi(argv[4]);assert(0<=start&&start<=end&&end<=(int)qs.size());for(int qi=start;qi<end;qi++){auto Q=qs[qi];auto fs=forbits(Q,literal);auto rs=rreps(Q);printf("Qindex=%d code=%d images=%d,%d,%d Fs=%zu Rs=%zu\n",qi,enc(Q),Q[0],Q[1],Q[2],fs.size(),rs.size());fflush(stdout);auto begin=std::chrono::steady_clock::now();U64 maps=0,etas=0,tuples=0,goodR=0;
 #pragma omp parallel for reduction(+:maps,etas,tuples,goodR) schedule(dynamic,1)
 for(int i=0;i<(int)fs.size();i++){auto c=search_one(Q,fs[i],rs,literal);maps+=c.maps;etas+=c.etas;tuples+=c.tuples;goodR+=c.goodR;}
 double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count();printf("DONE Qindex=%d pairs=%llu maps=%llu etas=%llu tuples=%llu goodR=%llu time=%.3f\n",qi,(unsigned long long)fs.size()*rs.size(),(unsigned long long)maps,(unsigned long long)etas,(unsigned long long)tuples,(unsigned long long)goodR,elapsed);fflush(stdout);}}
