#include <cstdint>
extern "C" int cuts(int m,int k,const uint32_t* adj,int nh,const uint32_t* hs,int full){
 if(m>31 || m<1 || k<0) return 0;
 uint32_t V=(1u<<m)-1;
 // A coloring is represented by mask C; force vertex zero into its complement.
 for(uint32_t C=0; C<=V; C+=2){
   if(__builtin_popcount(C)<k || __builtin_popcount(V^C)<k) continue;
   if(full){bool ok=true;for(int j=0;j<nh;++j){uint32_t t=C&hs[j];if(t && t!=hs[j]){ok=false;break;}}if(!ok)continue;}
   uint32_t un=C;int c=0;bool ok=true;uint32_t used=0;
   while(un){int i=__builtin_ctz(un);un&=un-1;uint32_t cross=adj[i]&(V^C);
     if(cross){if((cross&(cross-1))||(cross&used)){ok=false;break;}used|=cross; ++c;if(c>k){ok=false;break;}}
   }
   if(ok&&c==k)return 1;
 }
 return 0;
}
