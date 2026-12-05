#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
using Mat9=array<int,9>;
Mat9 trans9(Mat9 A){Mat9 B{};for(int x=0;x<9;x++)for(int y=0;y<9;y++)if(A[x]>>y&1)B[y]|=1<<x;return B;}
bool disjoint9(Mat9 A,Mat9 B){for(int a:A)for(int b:B)if(a==b)return false;return true;}
G pappusg(Mat9 A,Mat9 B,Mat9 C){G g;g.nb.resize(27);auto At=trans9(A),Bt=trans9(B),Ct=trans9(C);for(int v=0;v<27;v++){g.nb[v]=U(511)<<(9*(v/9));g.part.push_back(v/9);g.label.push_back(v);}for(int i=0;i<9;i++){g.nb[i]|=U(A[i])<<9|U(B[i])<<18;g.nb[9+i]|=U(At[i])|U(C[i])<<18;g.nb[18+i]|=U(Bt[i])|U(Ct[i])<<9;}return g;}
int main(int argc,char**argv){int trials=argc>1?stoi(argv[1]):100000;uint64_t seed=argc>2?stoull(argv[2]):7305;string prefix=argc>3?argv[3]:"pappus-three";mt19937_64 rng(seed);
 Mat9 A{};for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int s=0;s<3;s++)A[3*a+b]|=1<<(3*s+(b-s*a+9)%3);auto At=trans9(A);uint64_t tested=0;auto start=chrono::steady_clock::now();
 for(int trial=0;trial<trials;trial++){
  Mat9 p{0,1,2,3,4,5,6,7,8},q=p,r=p;shuffle(p.begin(),p.end(),rng);shuffle(q.begin(),q.end(),rng);shuffle(r.begin(),r.end(),rng);Mat9 B{},C{};
  for(int x=0;x<9;x++){B[x]=A[p[x]];for(int y=0;y<9;y++)if(A[q[x]]>>r[y]&1)C[x]|=1<<y;}
  if(!disjoint9(At,trans9(B))||!disjoint9(A,trans9(C))||!disjoint9(B,C))continue;
  tested++;G g=pappusg(A,B,C);if(kernel(g).three){save(g,prefix+"-27.json");cout<<"FOUND trial "<<trial<<" tested "<<tested<<" seed "<<seed<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}
 }
 cout<<"COMPLETE samples "<<trials<<" tested "<<tested<<" seed "<<seed<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
