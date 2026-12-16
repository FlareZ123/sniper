// Aligned one-star deletion projection families, direct/shifted macro replay.
#define A138_MACRO_LIBRARY
#include "macro_shift_agent138.cpp"
#undef A138_MACRO_LIBRARY
struct One{int family,a,b;L score;};
int main(int argc,char**argv){assert(argc>=8);r=atoi(argv[1]);int K=atoi(argv[2]),mode=atoi(argv[5]),count=atoi(argv[6]),downstream=atoi(argv[7]);assert(r>=2&&r<=9&&K>0&&K<=256&&mode>=0&&mode<=3&&count>=0);n=3*r+1;full=(1u<<n)-1;for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}Domain d(argv[3],argv[4]);vector<int>price(d.profit.begin(),d.profit.end());if(downstream){for(int i=(int)d.O.size()-1;i>=0;i--){M m=d.O[i];for(int p=2;p<n-1;p++)if((m>>p&3)==1){M q=m^(3u<<p);int j=d.oid[idx(q)];if(j>=0)price[i]=max(price[i],price[j]);}}}
 L score[32][32]={},score2[32]={};auto cost=[&](M m){if(m&3){if((m&3)==3){M f=early(m,false);return f&&allowed(f)?-int(d.cut[idx(f)]):0;}return -int(d.cut[idx(m)]);}int i=d.oid[idx(m)];return i>=0?price[i]:0;};
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){int w=cost(m);if(!w)continue;M tail=full&~7u,yes=m&tail,no=tail&~m;
  if((m&5)==5){for(M A=no;A;A&=A-1){int a=__builtin_ctz(A)+1;for(M B=A&(A-1);B;B&=B-1)score[a][__builtin_ctz(B)+1]+=w;}}
  if((m&7)==2){for(M A=yes;A;A&=A-1){int a=__builtin_ctz(A)+1;for(M B=no&~((1u<<a)-1);B;B&=B-1)score[a][__builtin_ctz(B)+1]+=w;}}
  if(!(m&7)){for(M B=yes;B;B&=B-1){int b=__builtin_ctz(B)+1;for(M A=no&((1u<<(b-1))-1);A;A&=A-1)score[__builtin_ctz(A)+1][b]+=w;}}
  M t=full&~15u;if((m&7)==5||(m&15)==10){for(M B=t&~m;B;B&=B-1)score2[__builtin_ctz(B)+1]+=w;}
  if(!(m&15)){for(M B=t&m;B;B&=B-1)score2[__builtin_ctz(B)+1]+=w;}
 }
 vector<One>rows;for(int a=4;a<n;a++)for(int b=a+1;b<=n;b++)rows.push_back({1,a,b,score[a][b]});for(int b=5;b<=n;b++)rows.push_back({2,3,b,score2[b]});sort(rows.begin(),rows.end(),[](auto&a,auto&b){return tie(a.score,a.family,a.a,a.b)>tie(b.score,b.family,b.a,b.b);});assert(count<=(int)rows.size());for(int j=0;j<min(30,(int)rows.size());j++)cerr<<"ONE STAR SCORE "<<rows[j].family<<' '<<rows[j].a<<' '<<rows[j].b<<' '<<rows[j].score<<"\n";if(mode==3)return 0;
 vector<int>sup(d.O.size()),rhs(d.gs);L check=0;for(M m=(1u<<r)-1;m<=full;m=nxt(m)){int w=0;for(int j=0;j<count;j++){auto z=rows[j];M A=1u<<(z.a-1),B=1u<<(z.b-1);if(z.family==1){if((m&5)==5&&!(m&(A|B)))w++;else if((m&7)==2&&(m&A)&&!(m&B))w++;else if(!(m&7)&&!(m&A)&&(m&B))w++;}else{if(((m&7)==5||(m&15)==10)&&!(m&B))w++;else if(!(m&15)&&(m&B))w++;}}if(!w)continue;check+=L(w)*cost(m);if(m&3){if((m&3)==3){M f=early(m,false);if(f&&allowed(f)){int i=d.sid[idx(f)];assert(i>=d.ns);rhs[i]+=w;}}else{int i=d.sid[idx(m)];assert(i>=0&&i<d.ns);rhs[i]+=w;}}else if(allowed(m)){int i=d.oid[idx(m)];assert(i>=0);sup[i]+=w;}}
 L want=0;for(int j=0;j<count;j++)want+=rows[j].score;assert(want==check);cerr<<"ONE STAR INCIDENCE count "<<count<<" score "<<check<<" supply "<<accumulate(sup.begin(),sup.end(),0LL)<<" rhs "<<accumulate(rhs.begin(),rhs.end(),0LL)<<"\n";if(mode!=1)solve(d,sup,rhs,K,false);if(mode!=0)solve(d,sup,rhs,K,true);}
