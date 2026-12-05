#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
using Mask=uint32_t;
Mask rotate_mask(Mask a,int k,int m){Mask full=(Mask(1)<<m)-1;return ((a<<k)|(a>>(m-k)))&full;}
Mask reflect_mask(Mask a,int m){Mask b=0;for(int x=0;x<m;x++)if(a>>x&1)b|=Mask(1)<<((m-x)%m);return b;}
Mask canonical(Mask a,int m){Mask r=a;for(int k=1;k<m;k++)r=min(r,rotate_mask(a,k,m));return r;}
bool compatible(Mask a,Mask b,int m){Mask full=(Mask(1)<<m)-1;for(int k=0;k<m;k++){Mask c=rotate_mask(b,k,m);if((a&c)==a||(a&c)==c||(a|c)==full)return false;}return true;}
G circulant(int m,Mask A,Mask B,Mask C){
 G g;g.nb.resize(3*m);for(int v=0;v<3*m;v++){g.nb[v]=((U(1)<<m)-1)<<(m*(v/m));g.label.push_back(v);g.part.push_back(v/m);}
 array<Mask,3>Ds={A,B,C};array<pair<int,int>,3>ijs={pair{0,1},pair{0,2},pair{1,2}};
 for(int k=0;k<3;k++){auto[i,j]=ijs[k];for(int x=0;x<m;x++)for(int d=0;d<m;d++)if(Ds[k]>>d&1){int v=i*m+x,w=j*m+(x+d)%m;g.nb[v]|=U(1)<<w;g.nb[w]|=U(1)<<v;}}
 return g;
}
int main(int argc,char**argv){
 int lo=argc>1?stoi(argv[1]):5,hi=argc>2?stoi(argv[2]):12;
 int mind=argc>3?stoi(argv[3]):3,maxd=argc>4?stoi(argv[4]):3;
 string prefix=argc>5?argv[5]:"circulant-three";
 double deadline=argc>6?stod(argv[6]):600;
 auto start=chrono::steady_clock::now();uint64_t total=0;
 for(int m=lo;m<=hi;m++){
  vector<Mask>ds;for(Mask a=0;a<(Mask(1)<<m);a++){int d=popcount(a);if(d>=mind&&d<=maxd&&d>=2&&d<=m-2&&canonical(a,m)==a)ds.push_back(a);}
  int z=ds.size();vector<vector<bool>>comp(z,vector<bool>(z)),refcomp(z,vector<bool>(z));
  for(int a=0;a<z;a++)for(int b=0;b<z;b++){comp[a][b]=compatible(ds[a],ds[b],m);refcomp[a][b]=compatible(ds[a],reflect_mask(ds[b],m),m);}
  uint64_t triples=0,calls=0;
  for(int a=0;a<z;a++)for(int b=a;b<z;b++)if(comp[a][b])for(int c=0;c<z;c++)if(refcomp[a][c]&&comp[b][c]){
   triples++;vector<Mask>phases;for(int t=0;t<m;t++)phases.push_back(rotate_mask(ds[c],t,m));sort(phases.begin(),phases.end());phases.erase(unique(phases.begin(),phases.end()),phases.end());
   for(Mask C:phases){calls++;total++;G g=circulant(m,ds[a],ds[b],C);if(kernel(g).three){save(g,prefix+"-"+to_string(3*m)+".json");cout<<"FOUND m "<<m<<" A "<<ds[a]<<" B "<<ds[b]<<" C "<<C<<" total_calls "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}
    if(total%10000==0){double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"progress m "<<m<<" a "<<a<<" b "<<b<<" c "<<c<<" total_calls "<<total<<" seconds "<<elapsed<<endl;if(elapsed>deadline)return 2;}
   }
  }
  cout<<"complete m "<<m<<" necklaces "<<z<<" triples "<<triples<<" calls "<<calls<<" total_calls "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
}
