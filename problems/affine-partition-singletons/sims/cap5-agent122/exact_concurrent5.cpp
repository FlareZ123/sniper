#define GRAPH_LINE_CAP 5
#define MULTISECANT_FAST_LIBRARY
#include "../multisecant_csp_fast122.cpp"
vector<int> unpack(Mask s){vector<int> v;while(s){v.push_back(__builtin_ctz(s));s&=s-1;}return v;}
int main(int argc,char**argv){prep();lower=argc>1?atoi(argv[1]):8;int limit=argc>2?atoi(argv[2]):100000;Mask X,Y[3];uint64_t nodes=0,passed=0,cut=0,rows=0,empty=0;while(cin>>X>>Y[0]>>Y[1]>>Y[2]){auto x=unpack(X);array<P,14> U;int j=0;for(int i=0;i<3;i++)for(int y:unpack(Y[i]))U[j++]={x[i],y,1};assert(j==12);U[j++]={0,1,0};U[j++]={1,0,0};FastCSP C(U,limit);bool ok=C.fastsolve();rows++;nodes+=C.nodes;empty+=C.empty;cut+=C.cut;passed+=ok;if(ok)cout<<X<<' '<<Y[0]<<' '<<Y[1]<<' '<<Y[2]<<'\n';if(rows%1000==0)cerr<<"rows="<<rows<<" pass="<<passed<<" cut="<<cut<<" nodes="<<nodes<<" cache="<<cache.size()<<"\n";if(cache.size()>100000)cache.clear();}cerr<<"rows="<<rows<<" pass="<<passed<<" cut="<<cut<<" nodes="<<nodes<<" cache="<<cache.size()<<" prefixes="<<prefixes<<" empty="<<empty<<"\n";}
