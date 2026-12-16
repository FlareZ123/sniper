#define main compressed_main
#include "countpoly.cpp"
#undef main
// A projection key encodes XOR of binary types and F5^3 coordinate sum.
int keyAdd(int a,int b){return (a/125^b/125)*125+add(a%125,b%125);}
int keyNeg(int a){return a/125*125+sc(a%125,4);}
int keyScale(int g,int u,int r){return ((r&1)?g:0)*125+sc(u,r);}
struct FullBasis{vector<pair<int,int>> e;};
struct HalfRow{uint64_t code;};
struct InputProfile{vector<int> m;};
vector<vector<int>> getProfiles(int s){vector<vector<int>> out;vector<int> m(12);int sing=0;for(int j=0;j<12;j++)sing=add(sing,sh[s][j]);function<void(int,int,int)> walk=[&](int i,int rem,int sum){if(i==12){if(!rem&&!sum)out.push_back(m);return;}for(int j=max(0,rem-3*(11-i));j<=min(3,rem);j++){m[i]=j;walk(i+1,rem-j,add(sum,sc(sh[s][i],2*j)));}};walk(0,13,sing);return out;}
vector<int> aggregate(int s,vector<int> m){vector<int> uniq(sh[s],sh[s]+12);sort(uniq.begin(),uniq.end());uniq.erase(unique(uniq.begin(),uniq.end()),uniq.end());vector<int> k(uniq.size());for(int j=0;j<12;j++)k[find(uniq.begin(),uniq.end(),sh[s][j])-uniq.begin()]+=m[j];return k;}
set<vector<int>> readSurvivors(int s,string fname){ifstream f(fname);string line;set<vector<int>> out;while(getline(f,line)){if(line.find("survive "+to_string(s)+" ")!=0)continue;string q=line.substr(line.find("counts ")+7);vector<int> k;string a;stringstream ss(q);while(getline(ss,a,',')){if(a.size())k.push_back(stoi(a));}out.insert(k);}return out;}
// All projection-shape symmetries including F5 quotient linear basis changes.
vector<array<int,12>> stabilizer(int s){vector<array<int,12>> perms;array<int,3> rows={0,1,2};do{array<int,3> lm={1,2,3};do{for(int a=0;a<4;a++)for(int b=0;b<4;b++){int shift[3]={a,b,a^b};array<int,12> p;for(int j=0;j<12;j++){int l=j%4;int v=l?lm[l-1]:0;p[j]=4*rows[j/4]+(v^shift[j/4]);}
 // Determine a unique quotient linear map taking ordered vectors u_j to u_{p_j}.
 int map[125];fill(map,map+125,-1);map[0]=0;vector<int> span={0};bool ok=true;for(int j=0;j<12&&ok;j++){int v=sh[s][j],w=sh[s][p[j]];if(map[v]>=0){if(map[v]!=w)ok=false;}else{vector<int> old=span;for(int c=1;c<5;c++)for(int x:old){int y=add(x,sc(v,c));map[y]=add(map[x],sc(w,c));span.push_back(y);}}}if(ok&&span.size()==125){set<int> im(map,map+125);if(im.size()==125)perms.push_back(p);}}}while(next_permutation(lm.begin(),lm.end()));}while(next_permutation(rows.begin(),rows.end()));return perms;}
// Symmetrization groups: split 5 as 3+2, 7 as 3+4; can also choose alternative 4+1 for 5.
struct Group{int n,g,u;};
int runFull(int s,const vector<int>&m,bool alt,bool verbose=true){vector<Group> groups;for(int j=0;j<12;j++){int n=2*m[j]+1;if(n<=4)groups.push_back({n,j+4,sh[s][j]});else{int a=alt?4:3;groups.push_back({a,j+4,sh[s][j]});groups.push_back({n-a,j+4,sh[s][j]});}}
 int g=groups.size();assert(g<=21);vector<FullBasis> basis;vector<pair<int,int>> ex;function<void(int,int,int)> walk=[&](int i,int rem,int parity){if(i==g){if(!parity)basis.push_back({ex});return;}for(int d=0;d<=min(groups[i].n,rem);d++){if(d)ex.emplace_back(i,d);walk(i+1,rem-d,parity^(d&1));if(d)ex.pop_back();}};walk(0,4,0);
 // Sort basis by degree then lex? Put low degree first.
 sort(basis.begin(),basis.end(),[](auto&a,auto&b){auto deg=[](auto&x){int r=0;for(auto [i,d]:x.e)r+=d;return r;};int da=deg(a),db=deg(b);return da!=db?da<db:a.e<b.e;});
 vector<int> left,right;long long pl=1,pr=1;vector<int> order(g);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return groups[a].n>groups[b].n;});for(int i:order){if(pl<=pr){left.push_back(i);pl*=groups[i].n+1;}else{right.push_back(i);pr*=groups[i].n+1;}}
 // Keep group 0 in left? complement is handled by comparing packed code to full-code minus it.
 vector<vector<HalfRow>> ls(2000),rs(2000);auto build=[&](const vector<int>&side,auto&dest){function<void(int,int,uint64_t)> gen=[&](int i,int sum,uint64_t code){if(i==(int)side.size()){dest[sum].push_back({code});return;}int j=side[i];auto v=groups[j];for(int r=0;r<=v.n;r++)gen(i+1,keyAdd(sum,keyScale(v.g,v.u,r)),code|(uint64_t(r)<<(3*j)));};gen(0,0,0);};build(left,ls);build(right,rs);
 uint64_t full=0;for(int i=0;i<g;i++)full|=uint64_t(groups[i].n)<<(3*i);int nb=basis.size(),nr=0;Gauss G(nb+1);
 // Evaluation order starts with projection-key 0, guaranteeing empty first; complement redundant.
 for(int k=0;k<2000;k++)for(auto&a:ls[k])for(auto&b:rs[keyNeg(k)]){uint64_t code=a.code|b.code;if(code>full-code)continue;vector<array<int,5>> pow(g);for(int j=0;j<g;j++){pow[j][0]=1;int z=(groups[j].n-2*int((code>>(3*j))&7)+10)%5;for(int d=1;d<=4;d++)pow[j][d]=pow[j][d-1]*z%5;}vector<Block> row(G.nb);for(int j=0;j<nb;j++){int v=1;for(auto [l,d]:basis[j].e){v=v*pow[l][d]%5;if(!v)break;}G.set(row,j,v);}G.set(row,nb,code==0?1:0);nr++;if(!G.insert(move(row))){if(verbose){cout<<"full excluded "<<s<<" alt "<<alt<<" rows "<<nr<<" rank "<<G.rank<<" vars "<<nb<<" m ";for(int v:m)cout<<v;cout<<"\n";}return 1;}}
 if(verbose){cout<<"full survive "<<s<<" alt "<<alt<<" rows "<<nr<<" rank "<<G.rank<<" vars "<<nb<<" m ";for(int v:m)cout<<v;cout<<"\n";}return 0;}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):0,b=argc>2?atoi(argv[2]):a+1;string fname0="count0.log",fname="count123.log";int limit=argc>3?atoi(argv[3]):1000000;for(int s=a;s<b;s++){auto ps=getProfiles(s);auto sym=stabilizer(s);auto sur=readSurvivors(s,s==0?fname0:fname);int ex=0,tot=0;vector<vector<int>> check;for(auto&m:ps){if(!sur.count(aggregate(s,m)))continue;bool canon=true;for(auto&p:sym){vector<int> k(12);for(int j=0;j<12;j++)k[p[j]]=m[j];if(k<m){canon=false;break;}}if(canon)check.push_back(m);}cout<<"full shape "<<s<<" profiles "<<ps.size()<<" aggregate survivors "<<sur.size()<<" stab "<<sym.size()<<" canon "<<check.size()<<"\n";cout.flush();for(auto&m:check){if(tot==limit)break;int r=runFull(s,m,false);if(!r)r=runFull(s,m,true);ex+=r;tot++;cout.flush();}cout<<"FULL RESULT "<<s<<" excluded "<<ex<<" / "<<tot<<"\n";}}
