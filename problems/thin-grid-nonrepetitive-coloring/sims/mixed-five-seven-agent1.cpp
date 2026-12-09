// New exact seam census; reuse orientation and symmetry routines.
#define main prior_four_mixed_replay
#include "mixed-template-grammar-agent1.cpp"
#undef main
Census seam_census(string m,int N){
 vector<array<int,5>> Aut;for(auto&p:P)if(applymask(m,p)==m)Aut.push_back(p);
 vector<string> cols;for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)
  if(allowed(m,a,b,1)&&allowed(m,b,c,1))cols.push_back(string{char('0'+a),char('0'+b),char('0'+c)});
 set<string> cur={""};vector<int> counts;
 for(int n=1;n<=N;n++){
  set<string> next;
  for(const auto&s:cur)for(const auto&c:cols){
   bool ok=true;if(!s.empty())for(int k=0;k<3;k++)if(!allowed(m,s[s.size()-3+k]-'0',c[k]-'0',2))ok=false;
   if(!ok)continue;
   string t=s+c;
   if(n>1&&!cur.count(normword(t.substr(3),Aut)))continue; // hereditary suffix
   string z=normword(t,Aut);if(next.count(z))continue;
   if(!Check(t).bad(s.size()))next.insert(z); // exact all-simple-path test
  }
  cur=move(next);counts.push_back(cur.size());if(cur.empty())break;
 }
 return {counts,cur};
}
void classify(int K,const map<string,int>&want,const map<int,int>&wantdead,int nt){
 auto T=templates(K);assert(T.size()==nt);map<int,int> deaths;map<string,int> survivors;
 for(auto&m:T){auto C=seam_census(m,22);if(C.words.empty())deaths[C.counts.size()]++;else survivors[m]=C.words.size();}
 assert(deaths==wantdead&&survivors==want);
 cout<<"PASS "<<K<<" mixed: "<<nt<<" templates, "<<survivors.size()<<" survivors at 22"<<endl;
}
void interior(string m,int cnt,int cut,int canonicalCount,string star="3333122221"){
 assert(normmask(star)=="1223223133");assert(m.size()==10&&count(m.begin(),m.end(),'3')==canonicalCount);
 for(int i=0;i<10;i++)assert(!((star[i]-'0')&~(m[i]-'0')));
 auto C=seam_census(m,30);assert(C.words.size()==cnt);int largest=0;
 for(auto&s:C.words){
  // The maximum symmetric trim needed to fit the fixed, not varying, star.
  for(int trim=0;trim<15;trim++){
   bool ok=true;for(int i=trim;i<30-trim;i++){
    for(int r=0;r<2;r++)if(!allowed(star,s[3*i+r]-'0',s[3*i+r+1]-'0',1))ok=false;
    if(i+1<30-trim)for(int r=0;r<3;r++)if(!allowed(star,s[3*i+r]-'0',s[3*i+r+3]-'0',2))ok=false;
   }
   if(ok){largest=max(largest,trim);break;}assert(trim<14);
  }
 }
 assert(largest==cut);cout<<"PASS "<<m<<" width30="<<cnt<<" max trim="<<cut<<endl;
 // A template automorphism can change a subtemplate in principle. Assert
 // that every automorphism fixes the particular star used in the test.
 for(auto&p:P)if(applymask(m,p)==m)assert(applymask(star,p)==star);
}
int main(int argc,char**argv){
 init();
 classify(5,{{"1223223333",972},{"1223233133",2584}},{{4,9},{5,1},{6,17},{7,1},{8,24},{9,18},{10,21},{11,5},{12,1},{14,5}},104);
 classify(6,{{"1223233333",7670},{"1223333133",3896},{"1233323133",1924},{"2233323233",486}},{{4,4},{6,3},{7,2},{8,7},{9,3},{10,11},{11,4},{12,4},{13,1},{14,9},{18,1}},53);
 assert(normmask("3333122223")=="1223223333"&&normmask("3333132221")=="1223233133");
 assert(normmask("3333332221")=="1223233333"&&normmask("3333133221")=="1223333133"&&normmask("3333132231")=="1233323133"&&normmask("3333322223")=="2233323233");
 interior("3333122223",3540,0,5);interior("3333132221",9306,3,5);
 interior("3333332221",25014,5,6);interior("3333133221",13040,3,6);interior("3333132231",6674,3,6);interior("3333322223",1770,0,6);
 if(argc>1){
  classify(7,{{"1223333333",8098},{"1233233333",25302},{"1233323333",14700},{"1233333133",6188},{"2233323333",5860}},{{7,1},{8,2},{9,1},{11,2},{13,1},{14,5},{15,2},{18,1}},20);
  interior("1223333333",22770,6,7,"1223223133");interior("1233333133",19230,3,7,"1223223133");interior("2233323333",17528,5,7,"2213123233");
 }
}
