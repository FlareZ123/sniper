// Mixed deletion/diagonal pair cuts on every small coordinate support.
struct SymBasis{uint32_t v[32]={};void add(uint32_t x){while(x){int h=31-__builtin_clz(x);if(v[h])x^=v[h];else{v[h]=x;return;}}}uint32_t reduce(uint32_t x)const{for(int h=31;h>=0;h--)if((x>>h&1)&&v[h])x^=v[h];return x;}};
uint32_t symouter(int x,int d){uint32_t u=0;int t=0;for(int i=0;i<d;i++)for(int j=i;j<d;j++,t++)if((x>>i&1)&&(x>>j&1))u|=1u<<t;return u;}
int sympos(int i,int j,int d){if(i>j)swap(i,j);return i*d-i*(i-1)/2+j-i;}
void mixed_support_pairs(Cover&c,SAT&s,int Y[16][17],int dg[16],int T){
 int C[4][4]={};for(int i=0;i<4;i++){C[i][i]=dg[1<<i];for(int j=i+1;j<4;j++)C[i][j]=C[j][i]=s.var();}
 int G[16][16]={};for(int l=1;l<16;l++)for(int m=l+1;m<16;m++){int a=-T;for(int i=0;i<4;i++)if(l>>i&1)for(int j=0;j<4;j++)if(m>>j&1){int b=C[i][j];a=a==-T?b:s.xor_(a,b);}G[l][m]=G[m][l]=a;}
 vector<int> allowed(c.sz);for(int q=1;q<c.sz;q++)for(int l=1;l<16;l++)if(!c.f[l][q])allowed[q]|=1<<l;
 U lv[16]={};for(int l=1;l<16;l++)lv[l]=lv[l&(l-1)]^c.z[__builtin_ctz(l)];
 long long supp=0,spaces=0,maps=0,clauses=0,full=0;
 for(U S=0;S<(1u<<c.n);S++){
  int h=__builtin_popcount(S);if(h>11)continue;Basis A;for(int l=1;l<16;l++)if(!(lv[l]&~S))A.add(l,0);int a=A.r,slack=h-2*a;if(slack<2||slack>3)continue;supp++;
  int d=a+2,lim=3-slack;vector<U> av;vector<int> ac;Basis V;for(int i=0;i<4;i++)if(A.v[i]){ac.push_back(A.v[i]);av.push_back(lv[A.v[i]]);V.add(av.back(),0);}U freeS=S;for(int i=0;i<c.n;i++)if(V.v[i])freeS&=~(1u<<i);
  vector<pair<int,U>> lifts;for(U w=freeS;w;w=(w-1)&freeS){int q=c.qmap[w];assert(q);if(allowed[q])lifts.push_back({q,w});}sort(lifts.begin(),lifts.end());
  for(size_t i=0;i<lifts.size();i++)for(size_t j=i+1;j<lifts.size();j++){
   auto[q1,w1]=lifts[i];auto[q2,w2]=lifts[j];int q3=q1^q2;if(q3<=q2||!allowed[q3])continue;
   vector<pair<int,int>> lm;for(int ls=allowed[q1];ls;ls&=ls-1){int l=__builtin_ctz(ls);for(int ms=allowed[q2];ms;ms&=ms-1){int m=__builtin_ctz(ms);if(l!=m&&(allowed[q3]>>(l^m)&1))lm.emplace_back(l,m);}}
   if(lm.empty())continue;spaces++;maps+=lm.size();
   SymBasis D;for(U t=S;t;t&=t-1){int v=__builtin_ctz(t),x=(((w1>>v)&1)<<a)|(((w2>>v)&1)<<(a+1));for(int k=0;k<a;k++)x|=((av[k]>>v)&1)<<k;D.add(symouter(x,d));}
   vector<uint32_t> low;for(int x=0;x<(lim?1<<d:1);x++)low.push_back(D.reduce(symouter(x,d)));sort(low.begin(),low.end());low.erase(unique(low.begin(),low.end()),low.end());
   int g1=0,g2=0;for(int k=0;k<4;k++){g1|=__builtin_parity(w1&c.dual[k])<<k;g2|=__builtin_parity(w2&c.dual[k])<<k;}
   uint32_t E1=1u<<sympos(a,a,d),E2=1u<<sympos(a+1,a+1,d),E3=1u<<sympos(a,a+1,d);
   for(auto[l,m]:lm){uint32_t base=0;for(int k=0;k<a;k++){if(__builtin_parity(ac[k]&l))base^=1u<<sympos(k,a,d);if(__builtin_parity(ac[k]&m))base^=1u<<sympos(k,a+1,d);}if(__builtin_parity(g1&m)^__builtin_parity(g2&l))base^=E3;
    int bad=0;for(int e=0;e<8;e++){uint32_t v=base^((e&1)?E1:0)^((e&2)?E2:0)^((e&4)?E3:0);if(binary_search(low.begin(),low.end(),D.reduce(v)))bad|=1<<e;}
    if(!bad)continue;vector<int> guard;for(int k=0;k<c.D;k++){guard.push_back(q1>>k&1?-Y[l][k]:Y[l][k]);guard.push_back(q2>>k&1?-Y[m][k]:Y[m][k]);}
    if(bad==255){s.clause(guard);clauses++;full++;continue;}
    for(int e=0;e<4;e++){if((bad>>e&1)&&(bad>>(e+4)&1)){auto v=guard;v.push_back(e&1?-dg[l]:dg[l]);v.push_back(e&2?-dg[m]:dg[m]);s.clause(v);clauses++;}else for(int f:{e,e+4})if(bad>>f&1){auto v=guard;v.push_back(f&1?-dg[l]:dg[l]);v.push_back(f&2?-dg[m]:dg[m]);v.push_back(f&4?-G[l][m]:G[l][m]);s.clause(v);clauses++;}}
   }
  }
 }
 cerr<<"mixed support pairs: supports="<<supp<<" spaces="<<spaces<<" maps="<<maps<<" clauses="<<clauses<<" full="<<full<<"\n";
}
