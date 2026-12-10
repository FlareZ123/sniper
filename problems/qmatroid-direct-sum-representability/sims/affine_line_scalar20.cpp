// Complete q=5 line-component family with projective trace normal in F5.
// Depends on exact affine_core_census20.cpp; reuse its field tables and sieve.
// ./line_scalar LO HI THREADS [class mask 1..31] [d0 index 0..30]
#define main affine_split_main
#include "affine_core_census20.cpp"
#undef main
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):100,threads=argc>3?atoi(argv[3]):4,sel=argc>4?atoi(argv[4]):31,group=argc>5?atoi(argv[5]):0;
 assert(0<=lo&&lo<hi&&hi<=217000&&threads>=1&&sel>0&&sel<=31&&group>=0&&group<31);init();cores.reserve(5);int h=P[group],hq=frob[h];
 for(int s=0;s<5;s++)if(sel>>s&1){
  int disc=ad[sub(mu[s][s],mu[3][s])][3];assert(disc);
  Mat a{mu[h][4],mu[h][sub(s,2)],mu[hq][sub(s,1)],hq};
  assert(sub(mu[a.a][a.d],mu[a.b][a.c])==mu[neg[disc]][mu[h][hq]]);
  cores.emplace_back(a,s==4?8:9,12);labels.push_back(s);
 }
 cout<<"READY classes="<<cores.size()<<" group="<<group<<" d0="<<h<<endl;
 omp_set_num_threads(threads);vector<Work> workers(threads);auto begin=chrono::steady_clock::now();int done=0;
#pragma omp parallel for schedule(dynamic,8)
 for(int j=lo;j<hi;j++){auto& w=workers[omp_get_thread_num()];search(theta[j],w,j==lo);int n;
#pragma omp atomic capture
  n=++done;if(n%1000==0){
#pragma omp critical
   cout<<"PROGRESS theta="<<n<<"/"<<hi-lo<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
  }}
 for(int i:labels){Stats s;for(auto& w:workers){auto t=w.st[i];s.theta+=t.theta;s.a_holes+=t.a_holes;s.b_holes+=t.b_holes;s.pairs+=t.pairs;s.visits+=t.visits;s.wins+=t.wins;s.empty+=t.empty;}assert(s.theta==hi-lo);cout<<"TOTAL group="<<group<<" class="<<i<<" range="<<lo<<":"<<hi<<" theta="<<s.theta<<" a_holes="<<s.a_holes<<" b_holes="<<s.b_holes<<" pair_holes="<<s.pairs<<" visits="<<s.visits<<" empty_a="<<s.empty<<" wins="<<s.wins<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
}
