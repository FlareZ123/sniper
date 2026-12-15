// Exact cut score table for arbitrary tail deletion triples. Input is a
// checked quotient cut and a checked literal matching-choice configuration.
#define main old_tuple_main
#include "tuple_transport_agent138.cpp"
#undef main
struct Triple{int a,b,c;M mask,b0,b1,b2,b3;map<int,array<L,3>>score;};
int main(int argc,char**argv){r=argc>1?atoi(argv[1]):9;assert(r>=2&&r<=9&&argc>=4);n=3*r+1;full=(1u<<n)-1;
 for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 int V=C[n][r];vector<char>cut(V),mc(V,-1);ifstream in(argv[2]);assert(in);char tag;M m;while(in>>tag>>m){assert(tag=='S'||tag=='I');cut[idx(m)]=1;}
 ifstream ch(argv[3]);assert(ch);M e,b,c;while(ch>>e>>b>>c){assert(!(e&(b|c))&&!(b&c));mc[idx(e)]=cut[idx(b)]+cut[idx(c)];}
 vector<Triple>ts;int a;while(cin>>a>>b>>c){assert(3<=a&&a<(int)b&&b<c&&c<=n);Triple t;t.a=a;t.b=b;t.c=c;t.mask=(1u<<(a-1))|(1u<<(b-1))|(1u<<(c-1));t.b0=((1u<<(a-1))-1)&~3u;t.b1=((1u<<(b-1))-1)&~((1u<<a)-1);t.b2=((1u<<(c-1))-1)&~((1u<<b)-1);t.b3=full&~((1u<<c)-1);ts.push_back(t);}
 vector<char>cost(V);vector<M>out;int nonzero=0;
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){int w=0;
  if(m&3){if((m&3)==3){M f=early(m,false);if(f&&allowed(f))w=-cut[idx(f)];}else w=-cut[idx(m)];}
  else if(allowed(m)){if(fibre(m))w=cut[idx(m)];else if(mc[idx(m)]>=0)w=mc[idx(m)];else{M f=early(m,false),g=early(m,true),l=pred(m);if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;w=cut[idx(f)]&&(!g||cut[idx(g)])&&(!l||cut[idx(l)]);}}
  cost[idx(m)]=w;if(!(m&3)&&allowed(m))out.push_back(m);
 }
 if(argc>4){if(string(argv[4])=="downstream"){for(auto it=out.rbegin();it!=out.rend();it++){M m=*it;int i=idx(m);for(int p=2;p<n-1;p++)if((m>>p&3)==1){M q=m^(3u<<p);if(allowed(q))cost[i]=max(cost[i],cost[idx(q)]);}}}else{ifstream pr(argv[4]);assert(pr);M m;int p;int ct=0;while(pr>>m>>p){assert(!(m&3)&&allowed(m)&&0<=p&&p<=2);cost[idx(m)]=p;ct++;}assert(ct==(int)out.size());}}
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){int w=cost[idx(m)];if(!w)continue;nonzero++;
  for(auto&t:ts){M hit=m&t.mask;if(!hit||(hit&(hit-1)))continue;int j=hit==(1u<<(t.a-1))?0:hit==(1u<<(t.b-1))?1:2;int p0=__builtin_popcount(m&t.b0),p1=__builtin_popcount(m&t.b1),p2=__builtin_popcount(m&t.b2),p3=__builtin_popcount(m&t.b3);int key=(m&3)|(p0<<2)|(p1<<6)|(p2<<10)|(p3<<14);t.score[key][j]+=w;}
 }
 cerr<<"score nonzero "<<nonzero<<" triples "<<ts.size()<<"\n";
 for(auto&t:ts)for(auto&[key,w]:t.score)cout<<t.a<<' '<<t.b<<' '<<t.c<<' '<<(key&3)<<' '<<((key>>2)&15)<<' '<<((key>>6)&15)<<' '<<((key>>10)&15)<<' '<<((key>>14)&15)<<' '<<w[0]<<' '<<w[1]<<' '<<w[2]<<'\n';
}
