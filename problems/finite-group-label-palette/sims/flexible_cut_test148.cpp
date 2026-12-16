// Separate diagnostic; compile with the same flags as normal_census148.cpp.
#define main oldmain
#include "normal_census148.cpp"
#undef main
int main(int argc,char**argv){
 int maxn=argc>1?atoi(argv[1]):8;
 for(int n:{6,8,10}){if(n>maxn)break;auto G=graphs(n);uint64_t total=0,star=0,cut=0,extra=0;U all=(1u<<n)-1;
#pragma omp parallel for reduction(+:total,star,cut,extra)
 for(int k=0;k<(int)G.size();k++){auto &j=G[k];U adj[10]={};for(auto e:j.E){adj[e.u]|=1u<<e.v;adj[e.v]|=1u<<e.u;}for(U F=0;F<=all;F++){total++;bool s=false,c=false;for(int v=0;v<n;v++)if(__builtin_popcount((adj[v]|(1u<<v))&~F)<=1){s=true;break;}if(s){star++;cut++;continue;}for(int w=-1;w<n&&!c;w++){if(w>=0&&(F>>w&1))continue;U allowed=F|(w>=0?(1u<<w):0),todo=all;while(todo){U z=todo&-todo,old=0;while(z!=old){old=z;for(U q=z;q;q&=q-1){int v=__builtin_ctz(q);z|=adj[v]&((allowed>>v&1)?~allowed:all);}}todo&=~z;if(__builtin_popcount(z)&1){c=true;break;}}}if(c){cut++;extra++;}}}
 cout<<n<<" graphs "<<G.size()<<" F patterns "<<total<<" star "<<star<<" cut "<<cut<<" extra "<<extra<<endl;
 }
}
