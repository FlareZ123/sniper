// Exact type-domain propagation for M5, using the triple-link parity/slack law.
#include <algorithm>
#include <cstring>
#include <utility>
#include <limits>
using Dom=uint16_t;
constexpr int K=11;
constexpr Dom SEL=Dom(63)<<5,UNSEL=31;
constexpr int HD[K]={1,2,3,4,5,0,1,2,3,4,5};
constexpr int CAT[K]={1,2,1,2,1,0,3,0,3,0,3}; // contribution indices: selected even, unselected even, unselected odd, selected odd
struct DomainState{Dom d[2][126];};
struct TableEntry{unsigned char lo=255,cost[6][4];bool done=false;};
int binom[21][7];
TableEntry tab[38760];
unsigned char cats[1<<K],hlo[1<<K],hhi[1<<K];
Dom categoryTypes[16],degreeRange[6][6];
int tri[84][6],triOf[126][4];
int countTarget[2][K],slackTarget[2];
uint64_t cspnodes=0,cspsweeps=0,cspleaves=0;
void initCSP(){
 for(int i=0;i<=20;i++){binom[i][0]=1;for(int j=1;j<=6;j++)binom[i][j]=(i?binom[i-1][j]+binom[i-1][j-1]:0);}
 for(int d=1;d<(1<<K);d++){int l=6,h=0,c=0;for(int k=0;k<K;k++)if(d&(1<<k)){l=min(l,HD[k]);h=max(h,HD[k]);c|=1<<CAT[k];}hlo[d]=l;hhi[d]=h;cats[d]=c;}
 for(int i=0;i<16;i++)for(int k=0;k<K;k++)if(i&(1<<CAT[k]))categoryTypes[i]|=1<<k;
 for(int l=0;l<=5;l++)for(int h=l;h<=5;h++)for(int k=0;k<K;k++)if(l<=HD[k]&&HD[k]<=h)degreeRange[l][h]|=1<<k;
 int ct[126]{};for(int t=0;t<84;t++){int j=0;Mask f=F[t];while(f){int v=first(f);f&=f-1;tri[t][j++]=v;triOf[v][ct[v]++]=t;}assert(j==6);}for(int i=0;i<126;i++)assert(ct[i]==4);
}
void fillTable(TableEntry&e,const int z[6],int j,int m,int o,int chosen[6]){
 if(j==6){if((m^o)&1)return;int v=m*(m-2)+o;assert(v>=0);e.lo=min(int(e.lo),v);for(int i=0;i<6;i++)e.cost[i][chosen[i]]=min(int(e.cost[i][chosen[i]]),v);return;}
 for(int c=0;c<4;c++)if(z[j]&(1<<c)){chosen[j]=c;fillTable(e,z,j+1,m+(c==0||c==3),o+(c==2||c==3),chosen);}
}
struct TriInfo{int order[6],mincost;TableEntry* entry;};
TriInfo getTri(const Dom*d,int t){
 int order[6]={0,1,2,3,4,5},z[6];for(int i=0;i<6;i++)z[i]=cats[d[tri[t][i]]];
 for(int i=1;i<6;i++){int j=i;while(j>0&&z[order[j-1]]>z[order[j]]){swap(order[j-1],order[j]);--j;}}
 int r=0,sz[6];for(int i=0;i<6;i++){sz[i]=z[order[i]];assert(sz[i]>=1);r+=binom[sz[i]-1+i][i+1];}assert(r<38760);
 auto&e=tab[r];if(!e.done){e.done=true;memset(e.cost,255,sizeof(e.cost));int chosen[6];fillTable(e,sz,0,0,0,chosen);}
 TriInfo res;copy(order,order+6,res.order);res.mincost=e.lo;res.entry=&e;return res;
}
bool reduce(Dom&d,Dom q,bool&changed){Dom old=d;d&=q;if(!d)return false;if(d!=old)changed=true;return true;}
bool propCSP(DomainState&x){
 for(;;){++cspsweeps;bool changed=false;
  Mask sm[2]{},sp[2]{};
  for(int i=0;i<2;i++){
   int mn[K]{},mx[K]{};for(int v=0;v<126;v++){
    Dom d=x.d[i][v];if(!d)return false;if(d&SEL)sp[i]|=bit(v);if(!(d&UNSEL))sm[i]|=bit(v);
    for(int k=0;k<K;k++)if(d&(1<<k)){mx[k]++;if(d==(1<<k))mn[k]++;}
   }
   for(int k=0;k<K;k++){
    if(mn[k]>countTarget[i][k]||mx[k]<countTarget[i][k])return false;
    if(mn[k]==countTarget[i][k]&&mx[k]>mn[k])for(int v=0;v<126;v++)if(x.d[i][v]!=(1<<k)&&!reduce(x.d[i][v],Dom(~(1<<k)),changed))return false;
    if(mx[k]==countTarget[i][k]&&mx[k]>mn[k])for(int v=0;v<126;v++)if(x.d[i][v]&(1<<k))if(!reduce(x.d[i][v],Dom(1<<k),changed))return false;
   }
  }
  // Old sm/sp are respectively lower and upper sets throughout the sweep.
  for(int i=0;i<2;i++)for(int v=0;v<126;v++){
   int j=1-i,l=pop(N[v]&sm[j]),h=pop(N[v]&sp[j]);Dom&d=x.d[i][v];if(!reduce(d,degreeRange[l][h],changed))return false;
   if(hhi[d]==l){Mask a=N[v]&~sm[j];while(a){int u=first(a);a&=a-1;if(!reduce(x.d[j][u],UNSEL,changed))return false;}}
   if(hlo[d]==h){Mask a=N[v]&sp[j];while(a){int u=first(a);a&=a-1;if(!reduce(x.d[j][u],SEL,changed))return false;}}
  }
  for(int i=0;i<2;i++){
   TriInfo a[84];int total=0;
   for(int t=0;t<84;t++){a[t]=getTri(x.d[i],t);total+=a[t].mincost;if(total>slackTarget[i])return false;}
   for(int t=0;t<84;t++){
    int cap=slackTarget[i]-total+a[t].mincost;auto&e=*a[t].entry;
    for(int p=0;p<6;p++){int c=0;for(int j=0;j<4;j++)if(e.cost[p][j]<=cap)c|=1<<j;if(!reduce(x.d[i][tri[t][a[t].order[p]]],categoryTypes[c],changed))return false;}
   }
  }
  if(!changed)return true;
 }
}
// All selection assignments are enumerated by binary splitting. At a fixed
// selection, exact neighbor degrees determine the type uniquely.
bool searchCSP(DomainState x){
 ++cspnodes;if(cspnodes%100000==0)cerr<<"progress nodes="<<cspnodes<<" sweeps="<<cspsweeps<<endl;if(!propCSP(x))return false;
 int bi=-1,bv=-1,bscore=-1;
 Mask sm[2]{},sp[2]{};for(int i=0;i<2;i++)for(int v=0;v<126;v++){Dom d=x.d[i][v];if(d&SEL)sp[i]|=bit(v);if(!(d&UNSEL))sm[i]|=bit(v);}
 for(int i=0;i<2;i++)for(int v=0;v<126;v++)if((x.d[i][v]&SEL)&&(x.d[i][v]&UNSEL)){
  int score=0;Mask q=N[v];while(q){int u=first(q);q&=q-1;Dom d=x.d[1-i][u];int l=pop(N[u]&sm[i]),h=pop(N[u]&sp[i]);int free=h-l;
   // Prefer variables in tight, short remaining degree constraints.
   score+=30/(free+1);if(hlo[d]==hhi[d])score+=40/(free+1);if(hlo[d]-l==1||h-hhi[d]==1)score+=20/(free+1);
  }
  if(score>bscore){bscore=score;bi=i;bv=v;}
 }
 if(bi<0){++cspleaves;cerr<<"DOMINATING WITNESS! ";for(int i=0;i<2;i++){for(int v=0;v<126;v++)if(x.d[i][v]&SEL)cerr<<V[v]<<",";cerr<<" / ";}cerr<<"\n";return true;}
 DomainState y=x;y.d[bi][bv]&=SEL;if(searchCSP(y))return true;x.d[bi][bv]&=UNSEL;return searchCSP(x);
}
