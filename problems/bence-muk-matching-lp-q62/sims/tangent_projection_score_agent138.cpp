// Score selected projection extensions on a corrected quotient cut.
#define main one_node_main
#include "tuple_transport_agent138.cpp"
#undef main
int main(int argc,char**argv){
 r=9;n=28;full=(1u<<n)-1;
 for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 int V=C[n][r];vector<char>cut(V),mc(V,-1);ifstream in(argc>1?argv[1]:"cut9.txt");assert(in);
 char tag;M m;while(in>>tag>>m){assert(tag=='S'||tag=='I');cut[idx(m)]=1;}
 if(argc>2){ifstream ch(argv[2]);assert(ch);M e,b,c;while(ch>>e>>b>>c){assert(!(e&(b|c))&&!(b&c));mc[idx(e)]=cut[idx(b)]+cut[idx(c)];}}
 L cost[32][4][16][3]={};
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){int w=0;
   if(m&3){if((m&3)==3){M f=early(m,false);if(f&&allowed(f))w=-cut[idx(f)];}else w=-cut[idx(m)];}
   else if(allowed(m)){if(fibre(m))w=cut[idx(m)];else if(mc[idx(m)]>=0)w=mc[idx(m)];else{M f=early(m,false),g=early(m,true),l=pred(m);if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;w=cut[idx(f)]&&(!g||cut[idx(g)])&&(!l||cut[idx(l)]);}}
   if(!w)continue;
   for(int a=2;a<=n-3;a++){int z=(m>>a)&7;if(z==1||z==2||z==4){int p=__builtin_popcount(m&((1u<<a)-1));cost[a][m&3][p][__builtin_ctz(z)]+=w;}}
 }
 for(int a=2;a<=n-3;a++)for(int c=0;c<4;c++)for(int p=0;p<r;p++)cout<<a+1<<' '<<c<<' '<<p<<' '<<cost[a][c][p][0]<<' '<<cost[a][c][p][1]<<' '<<cost[a][c][p][2]<<'\n';
}
