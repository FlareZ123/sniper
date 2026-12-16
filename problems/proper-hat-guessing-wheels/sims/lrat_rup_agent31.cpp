// Independent streaming checker for the positive-hint (RUP-only) LRAT fragment.
// A false/tautological assumption is allowed: negating a tautological clause
// immediately yields contradiction. Deleted clauses must never be used later.
// Usage: ./lratrup formula.cnf proof.lrat [trimmed.lrat]
// Optional dependency trimming retains only ancestors of the final empty clause.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
struct DB{vector<vector<int>>cl;vector<uint8_t>live;vector<int8_t>val;vector<int>trail;vector<vector<int>>dep;vector<off_t>offset;bool trim;uint64_t adds=0,dels=0,hints=0;int last=0;
 DB(int n,bool t):val(n+1),trim(t){cl.resize(1);live.resize(1);if(trim){dep.resize(1);offset.resize(1,-1);}}
 void ensure(int id){if(id<=0)throw runtime_error("invalid ID");if(id>=(int)cl.size()){cl.resize(id+1);live.resize(id+1);if(trim){dep.resize(id+1);offset.resize(id+1,-1);}}}
 void put(int id,vector<int>c){ensure(id);if(live[id]||id<=last)throw runtime_error("ID not fresh");for(int l:c)if(!l||abs(l)>=(int)val.size())throw runtime_error("literal range");cl[id]=move(c);live[id]=1;last=id;}
 bool assume(int l){int x=abs(l);if(!x||x>=(int)val.size())throw runtime_error("literal range");int8_t s=l>0?1:-1;if(val[x]==-s)return false;if(!val[x]){val[x]=s;trail.push_back(x);}return true;}
 void reset(){for(int x:trail)val[x]=0;trail.clear();}
 bool rup(const vector<int>&c,const vector<int>&hs){bool conflict=false;for(int l:c)if(!assume(-l))conflict=true;for(int id:hs){if(id<0)throw runtime_error("RAT not supported");if(id<=0||id>=(int)cl.size()||!live[id])throw runtime_error("hint not live");if(conflict)continue;int n=0,unit=0;bool sat=false;for(int l:cl[id]){int s=(l>0?1:-1)*val[abs(l)];if(s>0){sat=true;break;}if(!s){n++;unit=l;}}if(sat||n>1)throw runtime_error("hint not unit/conflict");if(!n)conflict=true;else if(!assume(unit))conflict=true;}reset();return conflict;}
};
static ll getnum(char*&p){while(*p==' '||*p=='\t'||*p=='\n'||*p=='\r')p++;if(!*p)throw runtime_error("unexpected EOL");char*q;ll x=strtoll(p,&q,10);if(p==q||x<numeric_limits<int>::min()||x>numeric_limits<int>::max())throw runtime_error("bad int");p=q;return x;}
int main(int argc,char**argv){if(argc<3||argc>4)return 2;try{ifstream in(argv[1]);string line;int n=-1,m=-1;while(getline(in,line)){if(line.empty()||line[0]=='c')continue;if(line[0]=='p'){istringstream s(line);string p,fmt;s>>p>>fmt>>n>>m;if(fmt!="cnf"||n<0||m<0)throw runtime_error("header");break;}throw runtime_error("header missing");}DB db(n,argc==4);vector<int>c;int l,id=0;while(in>>l){if(l)c.push_back(l);else{db.put(++id,move(c));c.clear();}}if(id!=m||!c.empty())throw runtime_error("input clause count");FILE*f=fopen(argv[2],"r");if(!f)throw runtime_error("proof open");char*buf=nullptr;size_t cap=0;off_t off=0;int empty=0;while(true){off=ftello(f);if(getline(&buf,&cap,f)<0)break;char*p=buf;int cid=getnum(p);while(*p==' ')p++;if(*p=='d'){p++;while((l=getnum(p))!=0){if(l<=0||l>=(int)db.live.size()||!db.live[l])throw runtime_error("delete missing clause");db.live[l]=0;vector<int>().swap(db.cl[l]);db.dels++;}continue;}vector<int>hs;while((l=getnum(p))!=0)c.push_back(l);while((l=getnum(p))!=0)hs.push_back(l);if(!db.rup(c,hs)){cerr<<"not RUP at "<<cid<<'\n';return 1;}bool isEmpty=c.empty();db.put(cid,move(c));c.clear();if(db.trim){db.offset[cid]=off;db.dep[cid]=hs;}db.adds++;db.hints+=hs.size();if(isEmpty){empty=cid;break;}if(db.adds%1000000==0)cerr<<"checked "<<db.adds<<" adds at ID "<<cid<<'\n';}if(!empty)throw runtime_error("no empty clause");cout<<"RUP ACCEPT input "<<m<<" additions "<<db.adds<<" deleted clauses "<<db.dels<<" hints "<<db.hints<<" empty ID "<<empty<<'\n';
 if(db.trim){vector<uint8_t>need(empty+1);need[empty]=1;uint64_t retained=0;for(int x=empty;x>m;x--)if(need[x]){retained++;for(int h:db.dep[x])need[h]=1;}FILE*out=fopen(argv[3],"w");if(!out)throw runtime_error("trim open");for(int x=m+1;x<=empty;x++)if(need[x]){if(db.offset[x]<0)throw runtime_error("missing dependency");fseeko(f,db.offset[x],SEEK_SET);ssize_t len=getline(&buf,&cap,f);if(len<0)throw runtime_error("trim seek");fwrite(buf,1,len,out);}fclose(out);cout<<"trimmed additions "<<retained<<'\n';}
 free(buf);fclose(f);return 0;}catch(exception&e){cerr<<"REJECT "<<e.what()<<'\n';return 1;}}
