/* Exact extension test for ternary degree-eleven WIN rows.
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=9 (or 27) ternary_extension25.cpp -o ext
   ./ext < all189.txt
   Each positive obstruction also passes the independent principal-minor search. */
#define main rank8_census_unused_main
#include "rank8_census.cpp"
#undef main
#define main pm_compare_unused_main
#include "flattening_compare.cpp"
#undef main
int main(){setup();assert(FG::q==9||FG::q==27);string line;int rows=0,win=0;uint64_t total=0,maxn=0;while(getline(cin,line)){if(line.empty())continue;istringstream s(line);string tag;int k,p[3][2],f;s>>tag>>k>>p[0][0]>>p[0][1]>>p[1][0]>>p[1][1]>>p[2][0]>>p[2][1]>>f;assert(tag=="WIN"&&irr(pack(f)));Field F(pack(f));vector<Pair> v={{1,2}};for(auto&a:p)v.push_back({pack(a[0]),pack(a[1])});Map m;for(int s=0;s<16;s++){W a=1;for(int i=0;i<4;i++)a=F.mm(a,v[i][s>>i&1]);m.insert(a,mon(s));}assert(m.ker.size()==5);vector<array<int,16>> K;for(W a:m.ker){array<int,16>b;for(int j=0;j<16;j++)b[j]=at(a,j);K.push_back(b);}bool bad=false;uint64_t n=0;array<int,16> sol{};for(int j=0;j<5&&!bad;j++){int np=1;for(int i=0;i<j;i++)np*=FG::q;for(int z=0;z<np;z++){int a=z;array<int,16> t=K[j];for(int i=0;i<j;i++){int v=a%FG::q;a/=FG::q;for(int l=0;l<16;l++)t[l]=FG::F.a[t[l]][FG::F.m[v][K[i][l]]];}FG::Mat T{};for(int l=0;l<16;l++)T[l%4][l/4]=t[l];n++;if(FG::real(T)){PM P;assert(P.real(T));bad=true;sol=t;break;}}}rows++;win+=!bad;total+=n;maxn=max(maxn,n);cout<<line<<" extensionGood="<<!bad<<" checked="<<n<<" tensor=";for(int x:sol)cout<<x<<",";cout<<"\n";}cerr<<"DONE q="<<FG::q<<" rows="<<rows<<" wins="<<win<<" tests="<<total<<" max="<<maxn<<"\n";}
