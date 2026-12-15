#define main oldmain
#include "../two-kernel-agent21/projected_holes.cpp"
#undef main
#include <omp.h>
#include <fstream>
Space<27> R;
// One-pair necessary condition. For each indexed pair, either its binary type is
// an internal affine-core type (z endpoints 0,0), or six distinct exterior singleton
// types must have nonempty translated literal domains (z endpoints -1,1).
template<int N> struct CoreFilter{
 const Space<N>& S;array<int,7> e,order;int total=0;B<N> F[7][N];
 CoreFilter(const Space<N>&s,array<int,7>const&a,array<B<N>,7>const&holes):S(s),e(a){for(int x:e)total=S.A[total][x];for(int i=0;i<7;i++)for(int x=0;x<N;x++)F[i][x]=S.shift(holes[i],S.neg[x]);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int i,int j){return holes[i].count()<holes[j].count();});}
 bool split(B<N> r,int sum){for(int x;(x=r.pop())>=0;)if(r.get(S.A[sum][S.neg[x]])||S.A[x][x]==sum)return true;return false;}
 int labels(int const*h,int*ell){int s=0;for(int j=0;j<7;j++)s=S.A[s][h[j]];for(int j=0;j<35;j++)ell[j]=S.A[s][S.A[S.A[h[trip[j][0]]][h[trip[j][1]]]][h[trip[j][2]]]];return S.neg[S.A[s][total]];}
 unsigned run(int const*h,unsigned alive){int ell[35];int Y=labels(h,ell);for(int i:order){B<N> r=F[i][0];for(int j=0;j<7;j++)r&=F[i][h[j]];int base=r.any();if(base&&split(r,S.A[e[i]][S.neg[Y]]))continue;U need=0;for(unsigned p=alive;p;p&=p-1)for(int j:planes[__builtin_ctz(p)].tri)need|=1ull<<j;int opt[35]={};for(U q=need;q;q&=q-1){int j=__builtin_ctzll(q);B<N> v=F[i][0];for(int k:trip[j])v&=F[i][h[k]];if(!v.any())continue;for(int k:other[j])v&=F[i][S.A[h[k]][ell[j]]];if(v.any())opt[j]=split(v,S.A[e[i]][S.neg[ell[j]]])?8:1;}
 for(unsigned p=alive;p;p&=p-1){int j=__builtin_ctz(p),n=base;for(int k:planes[j].tri)n+=opt[k];if(n<3)alive&=~(1u<<j);}if(!alive)return 0;}return alive;}
};
struct Scan13{int id;array<int,7>e,pe;array<B<81>,128>holes;array<B<27>,128>pholes;vector<int>H,fibers[27];int pi[81],ph[7],h[7];CoreFilter<27>*pf;CoreFilter<81>*f;long long pm=0,pp=0,fm=0,fp=0,fc=0;vector<pair<array<int,7>,unsigned>> cores;
 Scan13(int i,array<int,7>a):id(i),e(a){array<B<81>,128> ss;ss[0].set(0);for(int m=1;m<128;m++){int i=__builtin_ctz(unsigned(m));ss[m]=ss[m&(m-1)]|Q.shift(ss[m&(m-1)],e[i]);}for(int m=0;m<128;m++)holes[m]=~Q.negative(ss[127^m]);int best=1000,sc2=10000;
 // All 40 quotient lines; choose minimum number of projected literal holes.
 for(int l=1;l<81;l++)if(l<Q.neg[l]){int k=1;while(l/k%3==0)k*=3;int p[81],dir=l/k%3==1?l:Q.neg[l];for(int x=0;x<81;x++){int y=x;for(int z=0;z<x/k%3;z++)y=Q.A[y][Q.neg[dir]];assert(y/k%3==0);p[x]=y%k+(y/(3*k))*k;}B<27>b;for(B<81>a=holes[0];;){int x=a.pop();if(x<0)break;b.set(p[x]);}int sc=b.count(),s2=0;for(int i=0;i<7;i++){B<27>b;for(B<81>a=holes[1<<i];;){int x=a.pop();if(x<0)break;b.set(p[x]);}s2+=b.count();}if(sc<best||(sc==best&&s2<sc2)){best=sc;sc2=s2;copy(p,p+81,pi);}}
 for(int x=0;x<81;x++)if(holes[0].get(x))fibers[pi[x]].push_back(x);for(int x=0;x<27;x++)if(!fibers[x].empty())H.push_back(x);assert(int(H.size())==best);for(int m=0;m<128;m++)for(B<81>a=holes[m];;){int x=a.pop();if(x<0)break;pholes[m].set(pi[x]);}array<B<81>,7>f1;array<B<27>,7>p1;for(int i=0;i<7;i++){pe[i]=pi[e[i]];f1[i]=holes[1<<i];p1[i]=pholes[1<<i];}pf=new CoreFilter<27>(R,pe,p1);f=new CoreFilter<81>(Q,e,f1);}
 ~Scan13(){delete pf;delete f;}
 void lift(int d,unsigned p){if(d==7){fm++;unsigned q=f->run(h,p);if(q){fc++;fp+=__builtin_popcount(q);array<int,7>hh;copy(h,h+7,hh.begin());cores.push_back({hh,q});}return;}for(int x:fibers[ph[d]]){if(d&&ph[d]==ph[d-1]&&x<h[d-1])continue;h[d]=x;lift(d+1,p);}}
 void rec(int d,int lo){if(d==7){pm++;unsigned p=pf->run(ph,(1u<<30)-1);if(p){pp++;lift(0,p);}return;}for(int i=lo;i<int(H.size());i++){ph[d]=H[i];rec(d+1,i);}}
 void run(){rec(0,0);}
};
using Bit=B<81>;
vector<array<int,6>> Ns[3];
void makeNs(){array<int,6> base[3]={{16,17,18,19,20,21},{16,17,18,20,25,31},{16,17,18,20,24,30}};int W[8]={0,2,4,6,9,11,13,15};for(int c=0;c<3;c++){set<array<int,6>> seen;for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int d=1;d<8;d++)if(a!=b&&d!=a&&d!=b&&d!=(a^b)){array<int,6>N;for(int i=0;i<6;i++){int g=base[c][i];N[i]=16^(g&1)^W[((g&2)?a:0)^((g&4)?b:0)^((g&8)?d:0)];}array<int,6> best;best.fill(32);for(int t=0;t<16;t++){auto P=N;for(int&g:P)g^=t;sort(P.begin(),P.end());best=min(best,P);}seen.insert(best);}Ns[c].assign(seen.begin(),seen.end());cerr<<"N orientations "<<c<<' '<<Ns[c].size()<<'\n';}}
Bit sumset(Bit a,Bit b){if(a.count()>b.count())swap(a,b);Bit r;for(int x;(x=a.pop())>=0;){r|=Q.shift(b,x);if(r.count()==81)break;}return r;}
bool possible(array<Bit,6>d,int Y){for(auto x:d)if(!x.any())return false;sort(d.begin(),d.end(),[](Bit a,Bit b){return a.count()<b.count();});Bit r=d[0];for(int i=1;i<6;i++){r=sumset(r,d[i]);if(r.count()==81)return true;}return r.get(Y);}
struct Finish{
 int id;array<int,7>e;array<Bit,128>holes;Bit F[7][81];int total=0,C[7],Y;Bit K[16],H[7][16];long long np=0,sp=0,ep=0,ip=0;long long survivor[3]={};
 Finish(int id,array<int,7>a):id(id),e(a){for(int x:e)total=Q.A[total][x];array<Bit,128> ss;ss[0].set(0);for(int m=1;m<128;m++){int i=__builtin_ctz(unsigned(m));ss[m]=ss[m&(m-1)]|Q.shift(ss[m&(m-1)],e[i]);}for(int m=0;m<128;m++)holes[m]=~Q.negative(ss[127^m]);for(int i=0;i<7;i++)for(int x=0;x<81;x++)F[i][x]=Q.shift(holes[1<<i],Q.neg[x]);}
 void core(array<int,7>const&h,int p){int sum=0;for(int x:h)sum=Q.A[sum][x];Y=Q.neg[Q.A[sum][total]];for(int i=0;i<7;i++){int j=planes[p].tri[i];C[i]=Q.A[sum][Q.A[Q.A[h[trip[j][0]]][h[trip[j][1]]]][h[trip[j][2]]]];}fill(begin(K),end(K),Bit{});int ss[128]={};for(int m=0;m<128;m++){if(m)ss[m]=Q.A[ss[m&(m-1)]][C[__builtin_ctz(unsigned(m))]];K[sx[m]].set(ss[m]);}for(int i=0;i<7;i++)for(int g=0;g<16;g++){Bit r=Bit::all();for(Bit b=K[g];;){int x=b.pop();if(x<0)break;r&=F[i][x];if(!r.any())break;}H[i][g]=r;}}
 void test(int cat,array<int,6>const&N){np++;for(int i=0;i<7;i++){bool ok=false;for(int g=1;g<16&&!ok;g++)if(g==1||find(G,G+7,g)!=G+7){Bit r=H[i][g];for(int x;(x=r.pop())>=0;){int y=Q.A[e[i]][Q.neg[x]];if(H[i][g].get(y)){ok=true;ip++;break;}}}if(ok)continue;for(int g=16;g<32&&!ok;g++){array<Bit,6>d;for(int j=0;j<6;j++)d[j]=H[i][g^N[j]];if(possible(d,Y)){ok=true;ep++;}}if(!ok)return;}sp++;survivor[cat]++;}
 void run(Scan13 const&s){for(auto [h,q]:s.cores)for(;q;q&=q-1){core(h,__builtin_ctz(q));for(int c=0;c<3;c++)for(auto const&n:Ns[c])test(c,n);}}
};
int main(){init();makeNs();vector<array<int,7>> As;int id,h;while(cin>>id>>h){array<int,7>a;for(int&x:a)cin>>x;As.push_back(a);}assert(As.size()==80);long long pm=0,pp=0,fm=0,fc=0,fp=0,np=0,sp=0;
#pragma omp parallel for schedule(dynamic) reduction(+:pm,pp,fm,fc,fp,np,sp)
 for(int i=0;i<80;i++){Scan13 s(i+1,As[i]);s.run();Finish f(i+1,As[i]);f.run(s);pm+=s.pm;pp+=s.pp;fm+=s.fm;fc+=s.fc;fp+=s.fp;np+=f.np;sp+=f.sp;
#pragma omp critical
 cout<<"ORBIT "<<s.id<<" H "<<s.holes[0].count()<<" proj "<<s.H.size()<<" pm "<<s.pm<<" pp "<<s.pp<<" fm "<<s.fm<<" fc "<<s.fc<<" fp "<<s.fp<<" np "<<f.np<<" sp "<<f.sp<<endl;}
 cout<<"TOTAL "<<pm<<' '<<pp<<' '<<fm<<' '<<fc<<' '<<fp<<' '<<np<<' '<<sp<<endl;assert(pm==84537&&pp==3548&&fm==90786&&fc==1201&&fp==25994&&np==909790&&sp==0);}
