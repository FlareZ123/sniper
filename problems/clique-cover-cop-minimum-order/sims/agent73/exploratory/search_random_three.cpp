#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
G random_regular(int m,int d,mt19937_64&rng) {
 G g;g.nb.resize(3*m);for(int v=0;v<3*m;v++){g.nb[v]=((U(1)<<m)-1)<<(m*(v/m));g.label.push_back(v);g.part.push_back(v/m);}
 for(int i=0;i<3;i++)for(int j=i+1;j<3;j++) {
  vector<uint64_t>rows(m);for(int x=0;x<m;x++)for(int k=0;k<d;k++)rows[x]|=uint64_t(1)<<((x+k)%m);
  for(int step=0;step<40*m*d;step++) {
   int x=rng()%m,y=rng()%m;if(x==y)continue;
   uint64_t aa=rows[x]&~rows[y],bb=rows[y]&~rows[x];if(!aa||!bb)continue;
   int ka=rng()%popcount(aa),kb=rng()%popcount(bb);while(ka--)aa&=aa-1;while(kb--)bb&=bb-1;
   uint64_t a=aa&-aa,b=bb&-bb;rows[x]^=a|b;rows[y]^=a|b;
  }
  for(int x=0;x<m;x++)for(int y=0;y<m;y++)if(rows[x]>>y&1){int v=i*m+x,w=j*m+y;g.nb[v]|=U(1)<<w;g.nb[w]|=U(1)<<v;}
 }
 return g;
}
int main(int argc,char**argv) {
 int m=argc>1?stoi(argv[1]):10,d=argc>2?stoi(argv[2]):4,trials=argc>3?stoi(argv[3]):10000;
 uint64_t seed=argc>4?stoull(argv[4]):7304;string prefix=argc>5?argv[5]:"random-three";mt19937_64 rng(seed);
 auto start=chrono::steady_clock::now();
 for(int t=0;t<trials;t++){
  G g=random_regular(m,d,rng);if(kernel(g).three){save(g,prefix+"-"+to_string(3*m)+".json");cout<<"FOUND m "<<m<<" degree "<<d<<" trial "<<t<<" seed "<<seed<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}
  if((t+1)%1000==0)cout<<"progress m "<<m<<" degree "<<d<<" trials "<<t+1<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"COMPLETE m "<<m<<" degree "<<d<<" trials "<<trials<<" seed "<<seed<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
