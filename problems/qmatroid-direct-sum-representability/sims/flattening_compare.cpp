/* Independent support-forest principal-minor recognition versus geometry.
   g++ -O3 -march=native -std=c++17 -fopenmp -DPRIME=7 flattening_compare.cpp -o fg7
   ./fg7 [random_count=100000] [seed=20261208]
   PRIME=2 exhausts every nonzero tensor, other fields test both random
   tensors and random explicit determinant tensors. */
#include "flattening_geometry.cpp"
#include <omp.h>
using namespace std;using FG::F;using FG::q;using FG::Mat;
struct PM{
 int t[16],p[6],mat[4][4]={};
 static constexpr int edges[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}};
 int state[6],uf[4],tree[6];
 bool detcheck(){Mat M{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)M[i][j]=mat[i][j];return FG::det4(M)==t[15];}
 bool tr(int i,int j,int k){return F.a[F.mul3(mat[i][j],mat[j][k],mat[k][i])][F.mul3(mat[i][k],mat[k][j],mat[j][i])]==t[(1<<i)|(1<<j)|(1<<k)];}
 bool completeTri(int e){if(e==3)return tr(0,1,2);if(e==4)return tr(0,1,3);if(e==5)return tr(0,2,3)&&tr(1,2,3);return true;}
 bool vals(int e){if(e==6)return detcheck();int i=edges[e][0],j=edges[e][1],s=state[e];if(!s){mat[i][j]=mat[j][i]=0;return completeTri(e)&&vals(e+1);}int top=tree[e]?1:q-1;for(int a=1;a<=top;a++){mat[i][j]=(s&1)?a:0;mat[j][i]=s==3?F.m[p[e]][F.iv[a]]:s==2?a:0;if(completeTri(e)&&vals(e+1))return true;}return false;}
 int root(int i){while(i!=uf[i])i=uf[i];return i;}
 bool supp(int e){if(e==6){iota(uf,uf+4,0);for(int k=0;k<6;k++){int i=edges[k][0],j=edges[k][1];tree[k]=0;if(state[k]){int x=root(i),y=root(j);if(x!=y)tree[k]=1,uf[x]=y;}}return vals(0);}if(p[e]){state[e]=3;return supp(e+1);}for(int s=0;s<3;s++){state[e]=s;if(supp(e+1))return true;}return false;}
 bool real(const Mat&A){int k=0;while(k<16&&!A[k&3][k>>2])k++;if(k==16)return false;int c=F.iv[A[k&3][k>>2]];for(int i=0;i<16;i++)t[i]=F.m[A[(i^k)&3][(i^k)>>2]][c];assert(t[0]==1);for(int i=0;i<4;i++){int v=t[1<<i];for(int j=0;j<16;j++)if(j>>i&1)t[j]=F.sub(t[j],F.m[v][t[j^(1<<i)]]);}for(int e=0;e<6;e++){int s=(1<<edges[e][0])|(1<<edges[e][1]);p[e]=F.n[t[s]];}return supp(0);}
};
uint64_t rnd(uint64_t&x){x+=0x9e3779b97f4a7c15ull;uint64_t z=x;z=(z^(z>>30))*0xbf58476d1ce4e5b9ull;z=(z^(z>>27))*0x94d049bb133111ebull;return z^(z>>31);}
int minor(const Mat&M,int s){vector<int>I;for(int j=0;j<4;j++)if(s>>j&1)I.push_back(j);if(I.empty())return 1;int d=0;auto J=I;do{int a=1,inv=0;for(int i=0;i<(int)I.size();i++){a=F.m[a][M[I[i]][J[i]]];for(int j=0;j<i;j++)inv+=J[j]>J[i];}d=inv%2?F.sub(d,a):F.a[d][a];}while(next_permutation(J.begin(),J.end()));return d;}
int main(int argc,char**argv){uint64_t n=q==2?65535:argc>1?stoull(argv[1]):100000,seed=argc>2?stoull(argv[2]):20261208;atomic<uint64_t> good(0),bad(0),total(0);double st=omp_get_wtime();
#pragma omp parallel for schedule(static)
 for(uint64_t i=0;i<n;i++){uint64_t x=seed+i;Mat T{};for(int j=0;j<16;j++)T[j&3][j>>2]=q==2?((i+1)>>j&1):rnd(x)%q;if(T==Mat{})continue;PM p;bool r=FG::real(T),s=p.real(T);if(r!=s){bad++;if(bad<=5){
#pragma omp critical
 {cerr<<"MISMATCH q="<<q<<" rank="<<FG::rank(T)<<" geometry="<<r<<" principal="<<s<<" T=";for(int j=0;j<16;j++)cerr<<T[j&3][j>>2]<<",";cerr<<"\n";}}}good+=r;total++;if(q!=2){Mat M{};for(auto &u:M)for(auto &v:u)v=rnd(x)%q;for(int j=0;j<16;j++)T[j&3][j>>2]=minor(M,j);if(!FG::real(T)){bad++;cerr<<"EXPLICIT FAIL q="<<q<<"\n";}total++;}}
 cerr<<"DONE q="<<q<<" tested="<<total<<" random_real="<<good<<" mismatches="<<bad<<" seconds="<<omp_get_wtime()-st<<"\n";assert(!bad);}
