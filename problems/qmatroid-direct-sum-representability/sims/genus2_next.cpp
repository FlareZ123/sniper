/* Higher divisor-degree genus-two search: (2,3,4,4) and (3,3,3,4).
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 genus2_next.cpp -o genus2_next
   ./genus2_next 2344 [curve_start] [curve_end] or 3334. */
#define main genus2_full_unused_main
#include "genus2_full.cpp"
#undef main
Pair X={P{1,0},P{16,0}};
struct Triple{array<P,8> col;Map M;bool good;};
Triple triple(W h,const Pair&a,const Pair&b,const Pair&c){Triple T{};for(int t=0;t<8;t++){T.col[t]=mulp(mulp(a[t&1],b[t>>1&1],h),c[t>>2],h);T.M.insert(T.col[t],mon(t));}T.good=good3(T.M);return T;}
bool quad(W h,const Triple&T,const Pair&d,Map&M){vector<W> S{0};for(int t=0;t<16;t++){size_t n=M.ker.size();M.insert(mulp(T.col[t&7],d[t>>3],h),mon(t));if(M.ker.size()>n&&!addgood(S,M.ker.back()))return false;}return true;}
void printp(const Pair&a){for(P p:a)cout<<code(p.a)<<","<<code(p.b)<<",";}
int main(int argc,char**argv){setup();auto H=curves(),u3=irrs(3),u2=irrs(2);int mode=argc>1?atoi(argv[1]):2344;assert(mode==2344||mode==3334);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):H.size();assert(0<=lo&&lo<=hi&&hi<=(int)H.size());for(int k=lo;k<hi;k++){W h=H[k];auto C=funcs(h,u3);auto D=all4(h,u2);atomic<U> nt(0),ng(0),nq(0),nw(0);array<atomic<U>,17> ranks{};double st=omp_get_wtime();
#pragma omp parallel for schedule(dynamic,1)
 for(int i=0;i<(int)C.size();i++){if(mode==2344){for(int j=0;j<(int)D.size();j++){nt++;auto t=triple(h,X,C[i].pencil(),D[j].p);if(!t.good)continue;ng++;for(int l=j+1;l<(int)D.size();l++){nq++;Map m;if(!quad(h,t,D[l].p,m))continue;nw++;ranks[m.rank]++;
#pragma omp critical
 {cout<<"WIN h="<<code(h)<<" mode="<<mode<<" rank="<<m.rank<<" p=";printp(X);printp(C[i].pencil());printp(D[j].p);printp(D[l].p);cout<<" K=";for(W z:m.ker)cout<<code(z)<<",";cout<<endl;}}}}else{for(int j=i+1;j<(int)C.size();j++)for(int l=j+1;l<(int)C.size();l++){nt++;auto t=triple(h,C[i].pencil(),C[j].pencil(),C[l].pencil());if(!t.good)continue;ng++;for(auto f:D){nq++;Map m;if(!quad(h,t,f.p,m))continue;nw++;ranks[m.rank]++;
#pragma omp critical
 {cout<<"WIN h="<<code(h)<<" mode="<<mode<<" rank="<<m.rank<<" p=";printp(C[i].pencil());printp(C[j].pencil());printp(C[l].pencil());printp(f.p);cout<<" K=";for(W z:m.ker)cout<<code(z)<<",";cout<<endl;}}}}}
 cerr<<"DONE h="<<code(h)<<" mode="<<mode<<" triples="<<nt<<" goodt="<<ng<<" quad="<<nq<<" win="<<nw<<" ranks=";for(int i=0;i<=16;i++)if(ranks[i])cerr<<i<<":"<<ranks[i]<<",";cerr<<" seconds="<<omp_get_wtime()-st<<"\n";}}
