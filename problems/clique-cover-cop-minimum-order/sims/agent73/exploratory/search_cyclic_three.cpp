#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
G cyclicg(int m,uint64_t D){int n=3*m;G g;g.nb.resize(n);for(int v=0;v<n;v++){g.nb[v]=((U(1)<<m)-1)<<(m*(v/m));g.label.push_back(v);g.part.push_back(v/m);}for(int i=0;i<3;i++){int j=(i+1)%3;for(int a=0;a<m;a++)for(int b=0;b<m;b++)if(D>>((b-a+m)%m)&1){g.nb[i*m+a]|=U(1)<<(j*m+b);g.nb[j*m+b]|=U(1)<<(i*m+a);}}return g;}
int main(int argc,char**argv){int maxm=argc>1?stoi(argv[1]):13;string prefix=argc>2?argv[2]:"cyclic-three";auto start=chrono::steady_clock::now();uint64_t total=0;
 for(int m=5;m<=maxm;m++){uint64_t cases=0,necessary=0;for(uint64_t D=0;D<(uint64_t(1)<<m);D++){int d=popcount(D);if(d<2||d>m-2)continue;cases++;bool ok=true;for(int t=0;t<m;t++){uint64_t E=0;for(int x=0;x<m;x++)if(D>>x&1)E|=uint64_t(1)<<((t-x+m)%m);if(E==D || (E|D)==((uint64_t(1)<<m)-1)){ok=false;break;}}if(!ok)continue;necessary++;total++;G g=cyclicg(m,D);if(kernel(g).three){save(g,prefix+"-"+to_string(3*m)+".json");cout<<"FOUND m "<<m<<" D "<<D<<" candidates "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}}
 cout<<"m "<<m<<" subsets "<<cases<<" necessary "<<necessary<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
}
