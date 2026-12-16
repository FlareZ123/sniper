#define main rankone_base_main
#include "rankone_rows83.cpp"
#undef main
#include <map>
using P2=pair<int,int>;
struct Lift {int r,c;};
// r and c are linear maps on the coefficient space of D, packed by their values on basis vectors.
int normrow(int f,const array<int,16>& w,int d0){int u=app(trans[inv[w[d0]]],eval(f,d0));for(int i=0;i<4;i++)f^=app(trans[w[1<<i]],u)<<(3*i);assert(!eval(f,d0));return f;}
int normcol(int f,const array<int,16>& w,int d0){int v=app(inv[w[d0]],eval(f,d0));for(int i=0;i<4;i++)f^=app(w[1<<i],v)<<(3*i);assert(!eval(f,d0));return f;}
int mat4(int a,int r,int c,int D){int m=a|(c<<1);for(int i=0;i<3;i++){int v=((r>>i)&1)|(((D>>(3*i))&7)<<1);m|=v<<(4*(i+1));}return m;}
int app4(int a,int v){int w=0;for(int i=0;i<4;i++)if(v>>i&1)w^=(a>>(4*i))&15;return w;}
int rank4(int a){int n=0;for(int v=0;v<16;v++)n+=!app4(a,v);return 4-__builtin_ctz((unsigned)n);}
struct Stats {int singlines=0,full3=0,full4=0,full3withoutfull4=0;};
Stats stats(const array<int,16>& w,int f,int g){
 // coefficient x in low four bits; bit 4 is independent upper-left rank-one direction.
 int rr[32];for(int x=0;x<16;x++)for(int a=0;a<2;a++)rr[x+16*a]=rank4(mat4(a,eval(f,x),eval(g,x),w[x]));
 assert(rr[16]==1);int n1=0,n2=0,n3=0,n4=0;for(int x=1;x<32;x++){n1+=rr[x]==1;n2+=rr[x]==2;n3+=rr[x]==3;n4+=rr[x]==4;}assert(n1==1&&n2==0&&n3==8&&n4==22);
 Stats s;set<int> planes,threes,fours;
 for(int x=1;x<32;x++)for(int y=x+1;y<32;y++)if((x^y)>y){unsigned p=1u|(1u<<x)|(1u<<y)|(1u<<(x^y));if(rr[x]<4&&rr[y]<4&&rr[x^y]<4)s.singlines++;if(rr[x]==4&&rr[y]==4&&rr[x^y]==4)planes.insert((int)p);}
 for(int p:planes){unsigned P=p;for(int x=1;x<32;x++)if(!(P>>x&1)){unsigned q=P;bool ok=true;for(int y=0;y<32;y++)if(P>>y&1){if(rr[x^y]!=4){ok=false;break;}q|=1u<<(x^y);}if(ok)threes.insert((int)q);}}
 for(int p:threes){unsigned P=p;for(int x=1;x<32;x++)if(!(P>>x&1)){unsigned q=P;bool ok=true;for(int y=0;y<32;y++)if(P>>y&1){if(rr[x^y]!=4){ok=false;break;}q|=1u<<(x^y);}if(ok)fours.insert((int)q);}}
 s.full3=threes.size();s.full4=fours.size();for(int q:threes){bool covered=false;for(int p:fours)if((q&p)==q)covered=true;s.full3withoutfull4+=!covered;}
 return s;
}
int main(){vector<int> gl;for(int a=0;a<512;a++){int k=0;for(int v=1;v<8;v++)if(!app(a,v))k|=1<<v;ker[a]=k;rk[a]=3-__builtin_ctz((unsigned)(__builtin_popcount((unsigned)k)+1));trans[a]=tr(a);if(rk[a]==3)gl.push_back(a);}for(int a=0;a<512;a++)lker[a]=ker[trans[a]];for(int a:gl){for(int b:gl)if(mul(a,b)==273){inv[a]=b;break;}assert(inv[a]);}
 const vector<A4> ds={{385,162,12,80},{393,162,12,80},{417,162,12,80},{481,162,12,80},{425,226,12,80},{489,234,12,80},{161,266,12,80},{161,266,68,80}};
 int total=0;map<array<int,3>,int> counts;for(int k=0;k<(int)ds.size();k++){auto b=ds[k];assert(good(b));auto w=words(b);int id[512];fill(id,id+512,-1);for(int x=0;x<16;x++)id[w[x]]=x;int d0=1;while(rk[w[d0]]!=3)d0++;set<int> rows,cols;for(int f=0;f<4096;f++){
 if(eval(f,d0))continue;int seen=0;bool ok=true;for(int x=1;x<16;x++)if(rk[w[x]]==2){if(!dot(eval(f,x),__builtin_ctz((unsigned)ker[w[x]])))ok=false;}else seen|=1<<app(trans[inv[w[x]]],eval(f,x));if(ok&&seen==255)rows.insert(f);
 seen=0;ok=true;for(int x=1;x<16;x++)if(rk[w[x]]==2){if(!dot(eval(f,x),__builtin_ctz((unsigned)lker[w[x]])))ok=false;}else seen|=1<<app(inv[w[x]],eval(f,x));if(ok&&seen==255)cols.insert(f);
 }
 vector<array<int,6>> stab; // [L,R, preimage basis coefficient ...]
 for(int l:gl)for(int r:gl){array<int,6> s{l,r,0,0,0,0};bool ok=true;for(int i=0;i<4;i++){int x=id[mul(mul(inv[l],b[i]),inv[r])];if(x<0){ok=false;break;}s[i+2]=x;}if(ok)stab.push_back(s);}
 set<P2> pairs;for(int f:rows)for(int g:cols)pairs.insert({f,g});int n=0;cout<<"D class "<<k+1<<" normalized "<<rows.size()<<" x "<<cols.size()<<" stabilizer "<<stab.size()<<"\n";
 while(!pairs.empty()){auto [f,g]=*pairs.begin();set<P2> orb;for(auto s:stab){int a=0,c=0;for(int i=0;i<4;i++){a|=app(trans[s[1]],eval(f,s[i+2]))<<(3*i);c|=app(s[0],eval(g,s[i+2]))<<(3*i);}a=normrow(a,w,d0);c=normcol(c,w,d0);orb.insert({a,c});}for(auto q:orb)assert(pairs.erase(q)==1);n++;total++;auto t=stats(w,f,g);counts[{t.singlines,t.full3,t.full4}]++;cout<<"  R orbit "<<n<<" r,c "<<f<<","<<g<<" size "<<orb.size()<<" singular-lines "<<t.singlines<<" nonsingular-3spaces "<<t.full3<<" nonsingular-4spaces "<<t.full4<<" unextended-3spaces "<<t.full3withoutfull4<<"\n";
 }
 }
 cout<<"TOTAL R classes "<<total<<"\n";for(auto [t,n]:counts)cout<<"profile "<<t[0]<<","<<t[1]<<","<<t[2]<<": "<<n<<"\n";
}
