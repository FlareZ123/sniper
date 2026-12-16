#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
#include <set>
using Mat7=array<int,7>;
Mat7 transpose(Mat7 A){Mat7 B{};for(int x=0;x<7;x++)for(int y=0;y<7;y++)if(A[x]>>y&1)B[y]|=1<<x;return B;}
bool disjoint_families(Mat7 A,Mat7 B){for(int a:A)for(int b:B)if(a==b)return false;return true;}
G make_fano_graph(Mat7 A,Mat7 B,Mat7 C){G g;g.nb.resize(21);Mat7 At=transpose(A),Bt=transpose(B),Ct=transpose(C);for(int v=0;v<21;v++){g.nb[v]=U(127)<<(7*(v/7));g.part.push_back(v/7);g.label.push_back(v);}for(int i=0;i<7;i++){g.nb[i]|=U(A[i])<<7|U(B[i])<<14;g.nb[7+i]|=U(At[i])|U(C[i])<<14;g.nb[14+i]|=U(Bt[i])|U(Ct[i])<<7;}return g;}
int main(int argc,char**argv){string prefix=argc>1?argv[1]:"fano-three";Mat7 A{};for(int x=0;x<7;x++)for(int d:{0,1,3})A[x]|=1<<((x+d)%7);Mat7 At=transpose(A);
 set<Mat7>plane_set;Mat7 p{0,1,2,3,4,5,6};do{Mat7 lines{};for(int i=0;i<7;i++)for(int x=0;x<7;x++)if(A[i]>>x&1)lines[i]|=1<<p[x];sort(lines.begin(),lines.end());plane_set.insert(lines);}while(next_permutation(p.begin(),p.end()));
 if(plane_set.size()!=30)throw runtime_error("Fano plane count");vector<Mat7>bs,cs;for(Mat7 f:plane_set){if(disjoint_families(f,At))bs.push_back(f);if(disjoint_families(f,A))cs.push_back(f);}
 uint64_t permutations=0,candidates=0;auto start=chrono::steady_clock::now();cout<<"planes "<<plane_set.size()<<" Bchoices "<<bs.size()<<" Cchoices "<<cs.size()<<endl;
 for(Mat7 Bcols:bs){Mat7 B=transpose(Bcols);for(Mat7 Cfamily:cs){Mat7 perm{0,1,2,3,4,5,6};do{permutations++;Mat7 Ccols{};for(int j=0;j<7;j++)Ccols[j]=Cfamily[perm[j]];Mat7 C=transpose(Ccols);if(!disjoint_families(B,C))continue;candidates++;G g=make_fano_graph(A,B,C);if(kernel(g).three){save(g,prefix+"-21.json");cout<<"FOUND permutations "<<permutations<<" candidates "<<candidates<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}}while(next_permutation(perm.begin(),perm.end()));}}
 cout<<"COMPLETE permutations "<<permutations<<" candidates "<<candidates<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
